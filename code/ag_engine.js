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
//   dtrans <semitoni>           trasposizione del Drone
//   density <0..1>              probabilità dei colpi della voce Noise
// Outlet 0: verso le voci, con il nome della voce davanti ([route pad drone noise]):
//   pad n1..n4 <midi>, pad trig <n>, pad pos <0..1>
//   drone d1 | d2 <midi>
//   noise ta | tb <n> (colpo), noise la | lb <0..1> (livello del colpo)
//   rings strum, rings amp <0..1>, rings structure | brightness | damping | position <0..1>
//   clouds position <0..1>
//   plaits n1..n4 <midi>, plaits morph <0..1>, plaits trig
// Fase 3, dalla patch VCV: Marbles (modo T complementare, a ottavi) a ogni ottavo sceglie a caso
// Rings (strum) o Plaits (trigger, con un nuovo valore Y sul morph); 4 inviluppi di Stages in loop
// muovono structure, brightness, damping e position di Rings; un LFO lento (Veils) fa il tremolo di
// Rings; un random walk sposta la position di Clouds.
// Messaggi in più all'inlet 0 (dalle manopole): r_struct, r_bright, r_damp, r_pos, r_mod, r_trem,
//   c_pos, c_walk, p_morph, p_oct, p_bias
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
// Drone (Muxlicer + ABC + Octave della patch VCV): 8 passi, due voci a 4 passi di distanza,
// avanzano ogni 2 x Step Div battiti; note di base C1 e C2, ±0.6 ottave, quantizzate come gli accordi
const DRONE = [0.487, 0.777, 0.568, 0.004, 0.108, 0.010, 0.171, 0.838];
const DRONE_BASE = [24, 36];
// Noise: pattern dei due Mex (8 passi a ottavi): 0 = niente, 1 = colpo, 2 = colpo accentato
const MEX_A = [2, 1, 2, 1, 1, 1, 1, 0];
const MEX_B = [2, 0, 1, 2, 0, 2, 2, 2];
const NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
// insiemi di note (Quantizer della patch VCV): A = D E G A, B = C F G A
const sets = [
	[0, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0],
	[1, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0]
];

let bpmV = 114, playing = false, tick = 0, stepDiv = 8, chordDiv = 16, active = 0;
let count = 0, trigc = 0, waveV = 0.69, walkDepth = 1, walkRate = 0.278, w = 0, rangeV = 1;
let chord = [62, 64, 55, 69];
// fase 3: valori di base delle manopole e stato delle modulazioni
const R = { r_struct: 0.5, r_bright: 0.633, r_damp: 0.589, r_pos: 0.765, r_mod: 0.3, r_trem: 0.3,
	c_pos: 0.5, c_walk: 0.5, p_morph: 0.708, p_oct: -1, p_bias: 0.5 };
const STAGES_HZ = [0.05, 0.071, 0.039, 0.02];     // giri al secondo dei 4 inviluppi in loop
const stPh = [0, 0.25, 0.5, 0.75];
let trem = 0, cw = 0;
let droneStep = 0, dTrans = 0, densityV = 1, cntA = 0, cntB = 0;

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
	chord.forEach((n, i) => outlet(0, "pad", "n" + (i + 1), n));
	outlet(0, "pad", "trig", ++trigc);
	chord.forEach((n, i) => outlet(0, "plaits", "n" + (i + 1), n + 12 * R.p_oct));
	SEQ.forEach((s, i) => outlet(1, "seq", i, stepOf(i), s.steps));
	outlet(1, "chordtxt", "Set " + "AB"[active] + " · " + chord.map(noteName).join(" "));
}
// Stages, Veils e il walk di Clouds (a ogni sedicesimo)
function modulate() {
	const dt = 60 / bpmV / 4;
	const names = ["structure", "brightness", "damping", "position"], base = [R.r_struct, R.r_bright, R.r_damp, R.r_pos];
	for (let i = 0; i < 4; i++) {
		stPh[i] = (stPh[i] + STAGES_HZ[i] * dt) % 1;
		const env = 1 - Math.abs(2 * stPh[i] - 1);           // rampa su e giù
		outlet(0, "rings", names[i], clamp(base[i] + (env - 0.5) * R.r_mod, 0, 1));
	}
	trem = (trem + 0.13 * dt) % 1;
	outlet(0, "rings", "amp", 1 - R.r_trem * (0.5 + 0.5 * Math.sin(2 * Math.PI * trem)));
	cw = clamp(cw + (Math.random() * 2 - 1) * 0.04, -1, 1);
	outlet(0, "clouds", "position", clamp(R.c_pos + cw * R.c_walk * 0.4, 0, 1));
}
function makeDrone() {
	DRONE_BASE.forEach((b, i) => {
		const v = DRONE[(droneStep + i * 4) % 8];
		outlet(0, "drone", "d" + (i + 1), quantize(b + dTrans + 12 * (v - 0.5) * 1.2, sets[active]));
	});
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
		if (beat > 0 && beat % chordDiv === 0) { active ^= 1; sendSets(); makeDrone(); }
		if (beat > 0 && beat % stepDiv === 0) { count++; makeChord(); }
		if (beat > 0 && beat % (stepDiv * 2) === 0) { droneStep = (droneStep + 1) % 8; makeDrone(); }
		posText();
		outlet(1, "beat", beat % stepDiv, stepDiv);
	}
	// random walk (Bogaudio Walk): passo casuale, tenuto tra -1 e 1
	w = clamp(w + (Math.random() * 2 - 1) * walkRate * 0.15, -1, 1);
	// Noise: colpi a ottavi secondo i pattern dei Mex
	if (tick % 2 === 0) {
		const e = (tick / 2) % 8;
		if (MEX_A[e] && Math.random() < densityV) { outlet(0, "noise", "la", MEX_A[e] === 2 ? 1 : 0.6); outlet(0, "noise", "ta", ++cntA); }
		if (MEX_B[e] && Math.random() < densityV) { outlet(0, "noise", "lb", MEX_B[e] === 2 ? 1 : 0.6); outlet(0, "noise", "tb", ++cntB); }
	}
	// Marbles: a ogni ottavo Rings o Plaits
	if (tick % 2 === 0) {
		if (Math.random() < R.p_bias) {
			outlet(0, "plaits", "morph", clamp(R.p_morph + (Math.random() - 0.5) * 0.4, 0, 1));
			outlet(0, "plaits", "trig");
		} else outlet(0, "rings", "strum");
	}
	modulate();
	outlet(0, "pad", "pos", clamp(waveV + w * walkDepth * 0.3, 0, 1));
	tick++;
}

function sendTiming() { outlet(2, "interval", 60000 / bpmV / 4); outlet(0, "delay", "bpm", bpmV); }
function play(v) {
	playing = !!v;
	if (playing) { reset(); }
	sendTiming();
	outlet(2, playing ? 1 : 0);
}
function reset() {
	tick = 0; count = 0; active = 0; w = 0; droneStep = 0;
	sendSets();
	makeChord();
	makeDrone();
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
function dtrans(v) { dTrans = Math.round(clamp(v, -24, 24)); makeDrone(); }
function density(v) { densityV = clamp(v, 0, 1); }
function walkdepth(v) { walkDepth = clamp(v, 0, 1); }
function walkrate(v) { walkRate = clamp(v, 0, 1); }
function range_(v) { rangeV = clamp(+v, 0, 2); makeChord(); }
function anything() {
	const a = arrayfromargs(arguments);
	if (messagename === "bpm") bpm_(a[0]);
	else if (messagename === "wave") waveV = clamp(+a[0], 0, 1);
	else if (messagename === "range") range_(a[0]);
	else if (messagename in R) { R[messagename] = +a[0]; if (messagename === "p_oct") makeChord(); }
	else post("ag_engine: unknown message " + messagename + "\n");
}
function loadbang() { sendTiming(); sendSets(); makeChord(); makeDrone(); posText(); }
