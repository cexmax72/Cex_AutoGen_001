// ag_engine.js - Cex_AutoGen_001
// Motore generativo (oggetto [v8]): clock, 4 sequencer indirizzabili, due insiemi di note che si alternano,
// random walk per la posizione nella wavetable. Ricostruisce la prima catena della patch VCV regenera_patch.vcv:
//   Clocked 114 BPM -> clk1 = /8 battiti -> 4 AddrSeq (2, 7, 5, 4 passi; ±1 V; due con Octave -1 / +1)
//   -> Merge (4 voci) -> due Quantizer (D E G A, C F G A) -> SequentialSwitch su clk2 = /16 battiti -> VCO2 poly
//   Walk (rate 0.278) -> posizione della wavetable
//
// Il clock lo dà un [metro] a sedicesimi (interval e on/off li manda questo script, outlet 2).
//
// Inlet 0:
//   bang                        un sedicesimo dal metro
//   play <0/1> | bpm <n> | reset
//   stepdiv <battiti> | chorddiv <battiti> | swap (cambia subito insieme di note)
//   toggle <0|1> <0..11>        accende / spegne una nota dell'insieme A (0) o B (1)
//   range <0..2>                escursione dei sequencer in ottave (AddrSeq: ±1 V = ±1 ottava)
//   wave <0..1>                 posizione di base nella wavetable
//   walkrate <0..1> | walkdepth <0..1>   velocità e profondità del random walk sulla wavetable
// Outlet 0: verso gen~ ag_pad (n1..n4 <midi>, trig <n>, pos <0..1>)
// Outlet 1: verso l'interfaccia (postxt, chordtxt, seq <i> <passo> <passi>, set <0|1>, sets <24 valori>,
//           beat <battito nel passo> <battiti per passo>)
// Outlet 2: verso il metro (interval <ms>, 0/1)

autowatch = 1;
inlets = 1;
outlets = 3;

// sequencer (valori dei parametri della patch VCV: passi, direzione, select, 8 passi in volt, ottava)
const SEQ = [
	{ steps: 2, dir: -1, sel: 6, oct: 0, v: [0.777, 0.447, 0.835, 0.571, 0.267, 0.862, 0.615, -0.192] },
	{ steps: 7, dir: 1, sel: 1, oct: 0, v: [-0.534, 0.219, -0.128, 0.234, -0.287, 0.331, -0.149, 0.76] },
	{ steps: 5, dir: -1, sel: 5, oct: -1, v: [-0.134, 0.562, 0.14, -0.388, 0.603, 0.207, -0.524, -0.97] },
	{ steps: 4, dir: -1, sel: 4, oct: 1, v: [-0.578, 0.23, 0.017, 0.025, 0.365, -0.368, 0.308, -0.134] }
];
const NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
// insiemi di note (Quantizer della patch VCV): A = D E G A, B = C F G A
const sets = [
	[0, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0],
	[1, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0]
];

let bpmV = 114, playing = false, tick = 0, stepDiv = 8, chordDiv = 16, active = 0;
let count = 0, trigc = 0, waveV = 0.69, walkDepth = 1, walkRate = 0.278, w = 0, rangeV = 1;
let chord = [62, 64, 55, 69];

const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
const mod = (a, n) => ((a % n) + n) % n;

// passo corrente del sequencer i (AddrSeq: avanza a ogni clock, select sposta l'inizio)
function stepOf(i) {
	const s = SEQ[i];
	return mod(s.sel + s.dir * count, s.steps);
}
// nota più vicina accesa nell'insieme (a parità, quella sotto)
function quantize(m, mask) {
	if (!mask.some(x => x)) return Math.round(m);
	let best = Math.round(m), bd = 99;
	for (let n = Math.floor(m) - 12; n <= Math.ceil(m) + 12; n++) {
		if (!mask[mod(n, 12)]) continue;
		const d = Math.abs(n - m);
		if (d < bd - 1e-9) { bd = d; best = n; }
	}
	return best;
}
const noteName = n => NAMES[mod(n, 12)] + (Math.floor(n / 12) - 1);

function makeChord() {
	chord = SEQ.map((s, i) => quantize(60 + 12 * (s.v[stepOf(i)] * rangeV + s.oct), sets[active]));
	chord.forEach((n, i) => outlet(0, "n" + (i + 1), n));
	outlet(0, "trig", ++trigc);
	SEQ.forEach((s, i) => outlet(1, "seq", i, stepOf(i), s.steps));
	outlet(1, "chordtxt", "Set " + "AB"[active] + " · " + chord.map(noteName).join(" "));
}
function sendSets() {
	outlet(1, "sets", ...sets[0], ...sets[1]);
	outlet(1, "set", active);
}
function posText() {
	const beat = Math.floor(tick / 4);
	outlet(1, "postxt", "bar " + (Math.floor(beat / 4) + 1) + " · beat " + (beat % 4 + 1));
}

// un sedicesimo
function bang() {
	if (!playing) return;
	if (tick % 4 === 0) {
		const beat = tick / 4;
		if (beat > 0 && beat % chordDiv === 0) { active ^= 1; sendSets(); }
		if (beat > 0 && beat % stepDiv === 0) { count++; makeChord(); }
		posText();
		outlet(1, "beat", beat % stepDiv, stepDiv);
	}
	// random walk (Bogaudio Walk): passo casuale, tenuto tra -1 e 1
	w = clamp(w + (Math.random() * 2 - 1) * walkRate * 0.15, -1, 1);
	outlet(0, "pos", clamp(waveV + w * walkDepth * 0.3, 0, 1));
	tick++;
}

function sendTiming() { outlet(2, "interval", 60000 / bpmV / 4); }
function play(v) {
	playing = !!v;
	if (playing) { reset(); }
	sendTiming();
	outlet(2, playing ? 1 : 0);
}
function reset() {
	tick = 0; count = 0; active = 0; w = 0;
	sendSets();
	makeChord();
	posText();
}
function bpm_(v) { bpmV = clamp(+v || 114, 20, 300); sendTiming(); }
function stepdiv(v) { stepDiv = Math.max(1, Math.round(v)); }
function chorddiv(v) { chordDiv = Math.max(1, Math.round(v)); }
function swap() { active ^= 1; sendSets(); makeChord(); }
function toggle(s, k) {
	s = s ? 1 : 0; k = mod(Math.round(k), 12);
	sets[s][k] = sets[s][k] ? 0 : 1;
	sendSets();
	if (s === active) makeChord();
}
function walkdepth(v) { walkDepth = clamp(v, 0, 1); }
function walkrate(v) { walkRate = clamp(v, 0, 1); }
function range_(v) { rangeV = clamp(+v, 0, 2); makeChord(); }
function anything() {
	const a = arrayfromargs(arguments);
	if (messagename === "bpm") bpm_(a[0]);
	else if (messagename === "wave") waveV = clamp(+a[0], 0, 1);
	else if (messagename === "range") range_(a[0]);
	else post("ag_engine: unknown message " + messagename + "\n");
}
function loadbang() { sendTiming(); sendSets(); makeChord(); posText(); }
