// ag_launchpad.js - Cex_AutoGen_001
// Controller Novation Launchpad Mini MK3 (oggetto [v8]), seconda interfaccia USB
// ("MIDIIN2/MIDIOUT2 (LPMiniMK3 MIDI)" su Windows) in modalità Programmer.
// Pad 8x8 = note 11..88 (riga 1 in basso), colonna destra = CC 19..89, riga in alto = CC 91..98, logo = 99.
//
// Griglia (riga 1 = in alto):
//   1    seleziona Pad Drone Noise Rings Clouds Plaits (viola), Verb Delay (verde); bianco = selezionato
//   2-3  insieme di note A: riga 2 tasti neri (C# D# - F# G# A#), riga 3 tasti bianchi (C D E F G A B)
//   4-5  insieme di note B, come sopra. Ambra = nota accesa (più chiara sull'insieme che suona adesso)
//   6    mute degli 8 canali (rosso)
//   7    solo degli 8 canali (ambra)
//   8    avanzamento del passo dei sequencer (un pad per battito, fino a 8)
// Riga in alto: Play, Swap (cambia subito insieme di note), BPM -, BPM +, Rack, Orbit.
//
// Lo script legge e imposta i controlli della patch per nome (play, focus, layout, bpm, mute_*, solo_*),
// e riceve dal motore insiemi di note e battito.
// Inlet 0: i messaggi dell'outlet 1 di ag_engine.js (usa sets, set, beat), più init e release
// Inlet 1: byte MIDI grezzi da [midiin]
// Outlet 0: byte MIDI (liste) verso [midiout]
// Outlet 1: messaggi verso ag_engine.js (toggle, swap)

autowatch = 1;
inlets = 2;
outlets = 2;

const HDR = [0xF0, 0x00, 0x20, 0x29, 0x02, 0x0D];
const CH = ["pad", "drone", "noise", "rings", "clouds", "plaits", "verb", "delay"];
const VIOLET = [64, 60, 111], TEAL = [15, 79, 59], WHITE = [127, 127, 127], OFF = [0, 0, 0],
	RED = [127, 0, 0], AMBER = [120, 80, 8], GREEN = [16, 120, 30], GREY = [22, 22, 22], BLUE = [20, 60, 110];
const WHITE_KEYS = [0, 2, 4, 5, 7, 9, 11];             // colonne 0..6 della riga dei tasti bianchi
const BLACK_KEYS = [-1, 1, 3, -1, 6, 8, 10, -1];       // colonne 0..7 della riga dei tasti neri

let noteSets = [new Array(12).fill(0), new Array(12).fill(0)], active = 0, beatV = 0, beats = 8;
let shown = {}, ready = false, running = false;
const PATCHER = this.patcher;

function scale(c, f) { return [Math.round(c[0] * f), Math.round(c[1] * f), Math.round(c[2] * f)]; }
function padIndex(row, col) { return (8 - row) * 10 + col + 1; }   // row 0 = in alto
function ctl(n) { return PATCHER.getnamed(n) || null; }
function val(n) {
	const o = ctl(n);
	if (!o) return 0;
	const v = o.getvalueof();
	return +(Array.isArray(v) ? v[0] : v) || 0;
}
function setv(n, v) { const o = ctl(n); if (o) o.setvalueof(v); }

function keyNote(row, col) {   // riga 0 = neri, 1 = bianchi; -1 = nessuna nota
	return row === 0 ? BLACK_KEYS[col] : (col < 7 ? WHITE_KEYS[col] : -1);
}

function frame() {
	const F = {}, f = Math.round(val("focus"));
	for (let c = 0; c < 8; c++) {
		F[padIndex(0, c)] = c === f ? WHITE : scale(c < 6 ? VIOLET : TEAL, 0.5);
		for (let s = 0; s < 2; s++) for (let r = 0; r < 2; r++) {
			const n = keyNote(r, c), row = 1 + s * 2 + r;
			let col = OFF;
			if (n >= 0) col = noteSets[s][n] ? scale(AMBER, s === active ? 1 : 0.4) : (r === 0 ? scale(GREY, 0.6) : GREY);
			F[padIndex(row, c)] = col;
		}
		F[padIndex(5, c)] = val("mute_" + CH[c]) ? RED : scale(RED, 0.1);
		F[padIndex(6, c)] = val("solo_" + CH[c]) ? AMBER : scale(AMBER, 0.1);
		F[padIndex(7, c)] = c < beats ? (c === beatV ? WHITE : c < beatV ? scale(BLUE, 0.8) : scale(BLUE, 0.15)) : OFF;
	}
	for (let r = 0; r < 8; r++) F[(8 - r) * 10 + 9] = OFF;
	const lay = Math.round(val("layout"));
	F[91] = val("play") ? GREEN : scale(GREEN, 0.15);
	F[92] = AMBER;
	F[93] = GREY; F[94] = GREY;
	F[95] = lay === 0 ? WHITE : GREY;
	F[96] = lay === 1 ? WHITE : GREY;
	F[97] = OFF; F[98] = OFF;
	F[99] = f < 6 ? VIOLET : TEAL;
	return F;
}
function render(force) {
	if (!ready) return;
	const F = frame(), bytes = HDR.concat([0x03]);
	let n = 0;
	for (const k in F) {
		const key = F[k].join(",");
		if (!force && shown[k] === key) continue;
		shown[k] = key;
		bytes.push(0x03, +k, F[k][0], F[k][1], F[k][2]);
		n++;
	}
	if (!n) return;
	bytes.push(0xF7);
	outlet(0, bytes);
}
// i controlli possono cambiare dal mouse o dal Roto-Control: ridisegna ogni 50 ms (solo i LED cambiati)
const task = new Task(() => render(), this);
task.interval = 50;

function init() {
	ready = true; shown = {};
	outlet(0, HDR.concat([0x0E, 0x01, 0xF7]));   // modalità Programmer
	render(true);
	if (!running) { running = true; task.repeat(); }
}
function release() {
	if (!ready) return;
	const off = HDR.concat([0x03]);
	for (let r = 1; r <= 9; r++) for (let c = 1; c <= 9; c++) off.push(0x03, r * 10 + c, 0, 0, 0);
	off.push(0xF7);
	outlet(0, off);
	outlet(0, HDR.concat([0x0E, 0x00, 0xF7]));   // modalità Live
	ready = false; shown = {};
	task.cancel(); running = false;
}
function closebang() { release(); }
function notifydeleted() { release(); }

function anything() {
	if (inlet !== 0) return;
	const a = arrayfromargs(arguments);
	if (messagename === "sets" && a.length >= 24) noteSets = [a.slice(0, 12), a.slice(12, 24)];
	else if (messagename === "set") active = a[0] ? 1 : 0;
	else if (messagename === "beat") { beatV = a[0]; beats = Math.min(8, a[1]); }
	else return;
	render();
}

// ---------- ingresso MIDI ----------
let status = 0, data = [];
function msg_int(b) {
	if (inlet !== 1) return;
	if (b >= 0xF8) return;
	if (b >= 0x80) { status = b; data = []; return; }
	if (status === 0 || status === 0xF0) return;
	data.push(b);
	if (data.length < 2) return;
	const type = status & 0xF0, [d1, d2] = data;
	data = [];
	if (type === 0x90 && d2 > 0) pad(d1);
	else if (type === 0xB0 && d2 > 0) button(d1);
}
function pad(note) {
	const row = 8 - Math.floor(note / 10), col = (note % 10) - 1;
	if (row < 0 || row > 7 || col < 0 || col > 7) return;
	if (row === 0) setv("focus", col);
	else if (row >= 1 && row <= 4) {
		const s = row <= 2 ? 0 : 1, n = keyNote((row - 1) % 2, col);
		if (n >= 0) outlet(1, "toggle", s, n);
	}
	else if (row === 5) setv("mute_" + CH[col], val("mute_" + CH[col]) ? 0 : 1);
	else if (row === 6) setv("solo_" + CH[col], val("solo_" + CH[col]) ? 0 : 1);
	render();
}
function button(cc) {
	switch (cc) {
		case 91: setv("play", val("play") ? 0 : 1); break;
		case 92: outlet(1, "swap"); break;
		case 93: setv("bpm", val("bpm") - 1); break;
		case 94: setv("bpm", val("bpm") + 1); break;
		case 95: setv("layout", 0); break;
		case 96: setv("layout", 1); break;
	}
	render();
}
