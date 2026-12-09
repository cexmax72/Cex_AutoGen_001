// ag_roto.js - Cex_AutoGen_001
// Controller Melbourne Instruments Roto-Control (oggetto [v8]) in MIDI mode, con CC a 7 bit.
// Setup da importare in ROTO-SETUP: data/roto_setup.json (generato da other/genera_roto_setup.js).
// 4 banchi (1-8, 9-16, 17-24, 25-32, scelti con le frecce < > del Roto-Control) = 4 pagine;
// in ogni banco manopole 1-8 = CC 70..77, pulsanti 1-8 = CC 80..87; canale 16 per il banco 1, 15 per il 2,
// 14 per il 3, 13 per il 4 (canale e CC cambiabili dalla patch).
//
//   0 Mixer   volumi: Pad Drone Noise Rings Clouds Plaits Verb Delay   (nomi fissi sul display)
//   1 Voice   le 8 manopole della voce o dell'effetto selezionato (p_<canale>_1..8): i nomi veri nella patch
//   2 Sends   mandata A (Verb) delle 6 voci, poi Verb Size e Verb Decay
//   3 Engine  BPM, Step Div, Chord Div, Walk Rate, Walk Depth, Range, Comp, Master
// Gli 8 pulsanti, in ogni banco, selezionano Pad .. Plaits, Verb, Delay (il live.tab focus della patch);
// il LED acceso segna la selezione. Le manopole che non hanno ancora un controllo nella patch non fanno nulla.
//
// Lo script legge e imposta i controlli della patch per nome (varname); ogni 40 ms rilegge i controlli dei
// 4 banchi e rimanda il CC quando cambiano, così le manopole motorizzate seguono mouse, Launchpad e selezione.
//
// Inlet 0: page <0..3>, channel <1..16>, knobcc <n>, btncc <n>, refresh, release
// Inlet 1: byte MIDI grezzi da [midiin]
// Outlet 0: byte MIDI (liste) verso [midiout]
// Outlet 1: (libero)
// Outlet 2: set <testo> verso il commento della riga Roto-Control: i nomi veri delle 8 manopole del banco

autowatch = 1;
inlets = 2;
outlets = 3;

const NK = 8, NP = 4;
const CH = ["pad", "drone", "noise", "rings", "clouds", "plaits", "verb", "delay"];
const ECHO_MS = 300;        // dopo un movimento della manopola non le rimandiamo il valore

let page = 0, chan = 16, knobcc = 70, btncc = 80;
const grid = () => Array.from({ length: NP }, () => new Array(NK).fill(-1));
let sentK = grid(), touched = grid(), sentB = grid();
let running = false;
const PATCHER = this.patcher;

function pageChan(p) { return ((chan - 1 - p + 16) % 16) + 1; }
function chanPage(c) {
	const p = (chan - 1 - c + 16) % 16;
	return p < NP ? p : -1;
}
function focus() {
	const o = ctl("focus");
	return o ? Math.round(value(o)) || 0 : 0;
}

// nomi dei controlli della patch sulle 8 manopole del banco pg
function knobNames(pg) {
	if (pg === 0) return CH.map(c => "vol_" + c);
	if (pg === 1) { const c = CH[focus()]; return [1, 2, 3, 4, 5, 6, 7, 8].map(k => "p_" + c + "_" + k); }
	if (pg === 2) return CH.slice(0, 6).map(c => "sa_" + c).concat(["verb_size", "verb_decay"]);
	return ["bpm", "stepdiv", "chorddiv", "walkrate", "walkdepth", "range", "comp", "vol_master"];
}

// ---- lettura e scrittura dei controlli (live.dial, live.numbox, live.tab, live.gain~) ----
const infoCache = {};
function ctl(name) { return name ? PATCHER.getnamed(name) || null : null; }
function attr(o, a) { try { return o.getattr(a); } catch (e) { return null; } }
function info(name, o) {
	if (infoCache[name]) return infoCache[name];
	const r = attr(o, "_parameter_range");
	const type = +attr(o, "_parameter_type") || 0;           // 0 float, 1 int, 2 enum
	let lo = 0, hi = 1;
	if (type === 2) { lo = 0; hi = Math.max(1, (Array.isArray(r) ? r.length : 2) - 1); }
	else if (Array.isArray(r) && r.length >= 2) { lo = +r[0]; hi = +r[1]; }
	const ex = +attr(o, "_parameter_exponent") || 1;
	return (infoCache[name] = { lo, hi, ex, int: type !== 0 });
}
function toNorm(it, v) {
	const n = Math.max(0, Math.min(1, (v - it.lo) / (it.hi - it.lo || 1)));
	return it.ex !== 1 ? Math.pow(n, 1 / it.ex) : n;
}
function fromNorm(it, n) {
	const v = it.lo + (it.hi - it.lo) * (it.ex !== 1 ? Math.pow(n, it.ex) : n);
	return it.int ? Math.round(v) : v;
}
function value(o) {
	const v = o.getvalueof();
	return +(Array.isArray(v) ? v[0] : v);
}

// ---- MIDI ----
function cc(p, num, val) { outlet(0, 0xB0 | (pageChan(p) - 1), num & 127, val & 127); }

let mb = [];
function msg_int(b) {
	if (inlet !== 1) return;
	if (b >= 0xF8) return;
	if (b >= 0x80) { mb = [b]; return; }
	if (!mb.length) return;
	mb.push(b);
	if (mb.length === 3) {
		const [st, n, v] = mb;
		mb = [st];
		if ((st & 0xF0) === 0xB0) onCC(st & 15, n, v);
	}
}
function list() {
	if (inlet !== 1) return;
	const a = arrayfromargs(arguments);
	if (a.length === 3 && (a[0] & 0xF0) === 0xB0) onCC(a[0] & 15, a[1], a[2]);
}
function setPage(p) {
	if (p === page) return;
	page = p;
	const tab = ctl("rotopage");
	if (tab) tab.setvalueof(p);
}
function onCC(c, n, v) {
	const p = chanPage(c);
	if (p < 0) return;
	const k = n - knobcc, b = n - btncc;
	if (k >= 0 && k < NK) {
		setPage(p);
		const name = knobNames(p)[k], o = ctl(name);
		if (!o) return;
		touched[p][k] = Date.now();
		sentK[p][k] = v;
		o.setvalueof(fromNorm(info(name, o), v / 127));
	} else if (b >= 0 && b < NK && v > 0) {
		setPage(p);
		const f = ctl("focus");
		if (f) f.setvalueof(b);
	}
}

// ---- feedback verso manopole e LED ----
let lastFocus = -1;
function tick() {
	const now = Date.now(), f = focus();
	if (f !== lastFocus) { lastFocus = f; sentK[1] = new Array(NK).fill(-1); }
	for (let p = 0; p < NP; p++) {
		const names = knobNames(p);
		for (let k = 0; k < NK; k++) {
			const o = ctl(names[k]);
			const c = o ? Math.round(toNorm(info(names[k], o), value(o)) * 127) : 0;
			if (c !== sentK[p][k] && now - touched[p][k] > ECHO_MS) { sentK[p][k] = c; cc(p, knobcc + k, c); }
		}
		for (let b = 0; b < NK; b++) {
			const c = b === f ? 127 : 0;
			if (c !== sentB[p][b]) { sentB[p][b] = c; cc(p, btncc + b, c); }
		}
	}
}
let lastLabels = "";
const ALIAS = { vol_master: "Master", bpm: "BPM" };
function labels() {
	const names = knobNames(page);
	const s = names.map((nm, k) => {
		const o = ctl(nm);
		let l = o ? attr(o, "_parameter_shortname") : null;
		l = Array.isArray(l) ? l.join(" ") : l;
		return (k + 1) + " " + (o ? ALIAS[nm] || String(l || nm) : "-");
	}).join("  ·  ");
	if (s !== lastLabels) { lastLabels = s; outlet(2, "set", s); }
}
const task = new Task(() => { tick(); labels(); }, this);
task.interval = 40;
function start() { if (!running) { running = true; task.repeat(); } }
start();

function refresh() { sentK = grid(); sentB = grid(); }
function anything() {
	if (inlet !== 0) return;
	const a = arrayfromargs(arguments);
	if (messagename === "page") page = Math.max(0, Math.min(NP - 1, Math.round(a[0])));
	else if (messagename === "channel") { release(); chan = Math.max(1, Math.min(16, Math.round(a[0]))); refresh(); start(); }
	else if (messagename === "knobcc") { knobcc = Math.max(0, Math.min(120, Math.round(a[0]))); refresh(); }
	else if (messagename === "btncc") { btncc = Math.max(0, Math.min(120, Math.round(a[0]))); refresh(); }
}
function release() {
	for (let p = 0; p < NP; p++) for (let b = 0; b < NK; b++) cc(p, btncc + b, 0);
	sentB = grid();
	task.cancel(); running = false;
}
function notifydeleted() { task.cancel(); }
