// genera_patch.js - Cex_AutoGen_001
// Genera la patch principale (patchers/Cex_AutoGen_001.maxpat), la voce gen~ (patchers/ag_pad.gendsp),
// la patch di prova degli external vb.mi (patchers/ag_mitest.maxpat) e la tabella dei due layout in code/ag_layout.js.
// Uso:  node genera_patch.js
// ATTENZIONE: sovrascrive i file generati. Se modifichi una patch a mano in Max, non rilanciare lo script
// (o porta le modifiche qui). Il costruttore di patcher viene da Cex_GenPerf_001.
'use strict';
const fs = require('fs');
const path = require('path');

const OUTDIR = path.resolve(__dirname, '..', 'patchers');

// ---------- inlet/outlet degli oggetti usati ----------
function io(text) {
	const w = text.trim().split(/\s+/);
	const c = w[0];
	const nargs = w.length - 1;
	const S = 'signal';
	const tab = {
		'route': [2, nargs + 1], 'metro': [2, 1], 'loadbang': [1, 1], 'closebang': [1, 1], 'prepend': [1, 1],
		't': [1, nargs], 'delay': [2, 1], 'buffer~': [1, 2], 'midiin': [1, 1], 'midiout': [1, 0],
		'line~': [2, 2, [S, 'bang']], '*~': [2, 1, [S]], 'send~': [1, 0], 'receive~': [1, 1, [S]],
		'gen~': [1, 2, [S, S]], 'dac~': [2, 0], 'thispatcher': [1, 2],
		'vb.mi.rngs~': [8, 2, [S, S]], 'vb.mi.clds~': [10, 2, [S, S]], 'vb.mi.plts~': [8, 3, [S, S, '']],
		'sfrecord~': [2, 1, ['signal']],
		'vb.mi.mrbls~': [6, 7, [S, S, S, S, S, S, '']]
	};
	if (c === 'v8') {
		const n = { ag_engine: [1, 3], ag_layout: [1, 0], ag_mix: [1, 1], ag_roto: [2, 3], ag_launchpad: [2, 2], ag_rec: [1, 2] };
		for (const k in n) if (text.includes(k)) return [n[k][0], n[k][1], new Array(n[k][1]).fill('')];
		throw new Error('v8 sconosciuto: ' + text);
	}
	const r = tab[c];
	if (!r) throw new Error('oggetto sconosciuto nel generatore: ' + c);
	const types = r[2] || new Array(r[1]).fill('');
	return [r[0], r[1], types];
}

// ---------- costruttore di patcher ----------
class Patcher {
	constructor(rect, opts = {}) {
		this.rect = rect; this.opts = opts;
		this.boxes = []; this.lines = []; this.n = 0;
	}
	add(box, pres) {
		box.id = 'obj-' + (++this.n);
		if (pres) { box.presentation = 1; box.presentation_rect = pres; }
		this.boxes.push({ box });
		return box.id;
	}
	obj(text, x, y, pres) {
		const [ni, no, types] = io(text);
		return this.add({ maxclass: 'newobj', text, numinlets: ni, numoutlets: no, outlettype: types,
			patching_rect: [x, y, Math.max(40, text.length * 7 + 12), 22] }, pres);
	}
	msg(text, x, y, pres) {
		return this.add({ maxclass: 'message', text, numinlets: 2, numoutlets: 1, outlettype: [''],
			patching_rect: [x, y, Math.max(30, text.length * 7 + 14), 22] }, pres);
	}
	comment(text, x, y, w = 200, pres, extra = {}) {
		return this.add(Object.assign({ maxclass: 'comment', text, numinlets: 1, numoutlets: 0,
			patching_rect: [x, y, w, 20] }, extra), pres);
	}
	num(x, y, min, max, pres) {
		const b = { maxclass: 'number', numinlets: 1, numoutlets: 2, outlettype: ['', 'bang'],
			parameter_enable: 0, patching_rect: [x, y, 45, 22] };
		if (min !== undefined) b.minimum = min;
		if (max !== undefined) b.maximum = max;
		return this.add(b, pres);
	}
	flonum(x, y, min, max, pres) {
		return this.add({ maxclass: 'flonum', numinlets: 1, numoutlets: 2, outlettype: ['', 'bang'],
			parameter_enable: 0, format: 6, minimum: min, maximum: max, patching_rect: [x, y, 50, 22] }, pres);
	}
	toggle(x, y, pres) {
		return this.add({ maxclass: 'toggle', numinlets: 1, numoutlets: 1, outlettype: ['int'],
			parameter_enable: 0, patching_rect: [x, y, 24, 24] }, pres);
	}
	button(x, y, pres) {
		return this.add({ maxclass: 'button', numinlets: 1, numoutlets: 1, outlettype: ['bang'],
			parameter_enable: 0, patching_rect: [x, y, 24, 24] }, pres);
	}
	inlet(x, y, comment) {
		return this.add({ maxclass: 'inlet', numinlets: 0, numoutlets: 1, outlettype: [''],
			comment: comment || '', patching_rect: [x, y, 30, 30] });
	}
	outlet(x, y, comment) {
		return this.add({ maxclass: 'outlet', numinlets: 1, numoutlets: 0,
			comment: comment || '', patching_rect: [x, y, 30, 30] });
	}
	ezdac(x, y, pres) {
		return this.add({ maxclass: 'ezdac~', numinlets: 2, numoutlets: 0, patching_rect: [x, y, 45, 45] }, pres);
	}
	v8ui(file, outs, rect, pres) {
		return this.add({ maxclass: 'v8ui', filename: file, numinlets: 1, numoutlets: outs,
			outlettype: new Array(outs).fill(''), parameter_enable: 0, patching_rect: rect,
			textfile: { filename: file, flags: 0, embed: 0, autowatch: 1 } }, pres);
	}
	// live.dial: type 1 = intero, 0 = float. init = valore iniziale (facoltativo)
	// unit = parameter_unitstyle (2 ms, 3 Hz, 4 dB, 7 semitoni), exp = parameter_exponent, hidden = nascosto in esecuzione
	dial(name, short, min, max, x, y, pres, opts = {}) {
		const type = opts.float ? 0 : 1;
		const valueof = { parameter_longname: name, parameter_shortname: short, parameter_type: type,
			parameter_mmin: min, parameter_mmax: max, parameter_unitstyle: opts.unit !== undefined ? opts.unit : (opts.float ? 1 : 0),
			parameter_modmode: 0 };
		if (opts.exp) valueof.parameter_exponent = opts.exp;
		if (opts.init !== undefined) { valueof.parameter_initial_enable = 1; valueof.parameter_initial = [opts.init]; }
		if (opts.enum) { valueof.parameter_type = 2; valueof.parameter_enum = opts.enum; valueof.parameter_mmax = opts.enum.length - 1; valueof.parameter_unitstyle = 9; }
		const b = { maxclass: 'live.dial', numinlets: 1, numoutlets: 2, outlettype: ['', 'float'],
			parameter_enable: 1, patching_rect: [x, y, 44, 48], varname: name,
			saved_attribute_attributes: { valueof } };
		if (opts.color) { b.activedialcolor = opts.color; b.activeneedlecolor = opts.color; }
		if (opts.hidden) b.hidden = 1;
		return this.add(b, pres);
	}
	// live.gain~ orizzontale (mono o stereo), in dB
	gain(name, short, x, y, pres, init = -6, ch = 1) {
		const sig = new Array(ch).fill('signal');
		return this.add({ maxclass: 'live.gain~', numinlets: ch, numoutlets: ch + 3, outlettype: sig.concat(['', 'float', 'list']),
			channels: ch, orientation: 1, showname: 0, shownumber: 1, parameter_enable: 1,
			patching_rect: [x, y, 100, 20], varname: name,
			saved_attribute_attributes: { valueof: { parameter_longname: name, parameter_shortname: short, parameter_type: 0,
				parameter_mmin: -70, parameter_mmax: 6, parameter_initial_enable: 1, parameter_initial: [init],
				parameter_unitstyle: 4, parameter_modmode: 0 } } }, pres);
	}
	// umenu (voci riempite da messaggi clear / append)
	umenu(x, y, pres) {
		return this.add({ maxclass: 'umenu', numinlets: 1, numoutlets: 3, outlettype: ['int', '', ''],
			parameter_enable: 0, items: [], patching_rect: [x, y, 130, 22] }, pres);
	}
	// live.numbox intero (unit 5 = %)
	numbox(name, short, min, max, x, y, pres, unit = 5) {
		return this.add({ maxclass: 'live.numbox', numinlets: 1, numoutlets: 2, outlettype: ['', 'float'],
			parameter_enable: 1, patching_rect: [x, y, 50, 15], varname: name,
			saved_attribute_attributes: { valueof: { parameter_longname: name, parameter_shortname: short, parameter_type: 1,
				parameter_mmin: min, parameter_mmax: max, parameter_initial_enable: 1, parameter_initial: [0],
				parameter_unitstyle: unit, parameter_modmode: 0 } } }, pres);
	}
	// live.menu
	menu(name, items, x, y, pres, init = 0) {
		return this.add({ maxclass: 'live.menu', numinlets: 1, numoutlets: 3, outlettype: ['', '', 'float'],
			parameter_enable: 1, patching_rect: [x, y, 50, 15], varname: name,
			saved_attribute_attributes: { valueof: { parameter_enum: items, parameter_longname: name, parameter_shortname: name,
				parameter_type: 2, parameter_mmax: items.length - 1, parameter_initial_enable: 1, parameter_initial: [init],
				parameter_unitstyle: 9, parameter_modmode: 0 } } }, pres);
	}
	tab(name, items, rect, pres, init) {
		const valueof = { parameter_enum: items, parameter_longname: name,
			parameter_shortname: name, parameter_type: 2, parameter_mmax: items.length - 1,
			parameter_unitstyle: 9, parameter_modmode: 0 };
		if (init !== undefined) { valueof.parameter_initial_enable = 1; valueof.parameter_initial = [init]; }
		return this.add({ maxclass: 'live.tab', numinlets: 1, numoutlets: 3, outlettype: ['', '', 'float'],
			parameter_enable: 1, num_lines_patching: 1, num_lines_presentation: 1, patching_rect: rect, varname: name,
			saved_attribute_attributes: { valueof } }, pres);
	}
	// live.text in modalità toggle
	ltext(name, label, rect, pres, color) {
		const b = { maxclass: 'live.text', numinlets: 1, numoutlets: 2, outlettype: ['', ''],
			parameter_enable: 1, mode: 1, text: label, texton: label, patching_rect: rect, varname: name,
			saved_attribute_attributes: { valueof: { parameter_enum: ['val1', 'val2'], parameter_longname: name,
				parameter_shortname: name, parameter_type: 2, parameter_mmax: 1, parameter_modmode: 0 } } };
		if (color) b.activebgoncolor = color;
		return this.add(b, pres);
	}
	// live.text in modalità bottone (senza parametro): un clic = un bang dall'uscita 0
	lbutton(name, label, rect, pres) {
		return this.add({ maxclass: 'live.text', numinlets: 1, numoutlets: 2, outlettype: ['', ''],
			parameter_enable: 0, mode: 0, text: label, texton: label, patching_rect: rect, varname: name }, pres);
	}
	// tooltip mostrato al passaggio del mouse (attributo hint della box)
	hint(id, text) {
		const b = this.boxes.find(x => x.box.id === id);
		if (b) b.box.hint = text;
		return id;
	}
	// riquadro di sfondo (layer background) per raggruppare un modulo in presentazione
	panel(rect, pres) {
		return this.add({ maxclass: 'panel', numinlets: 1, numoutlets: 0, background: 1, border: 0, rounded: 8,
			bgcolor: [0.19, 0.19, 0.2, 1], patching_rect: rect }, pres);
	}
	name(id, varname) {
		const b = this.boxes.find(x => x.box.id === id);
		if (b) b.box.varname = varname;
		return id;
	}
	hide(id) {
		const b = this.boxes.find(x => x.box.id === id);
		if (b) b.box.hidden = 1;
		return id;
	}
	link(a, ao, b, bi) {
		this.lines.push({ patchline: { source: [a, ao], destination: [b, bi] } });
	}
	toJSON() {
		const p = {
			fileversion: 1,
			appversion: { major: 9, minor: 0, revision: 0, architecture: 'x64', modernui: 1 },
			classnamespace: 'box',
			rect: this.rect,
			default_fontsize: 12.0,
			gridsize: [15.0, 15.0],
			boxes: this.boxes,
			lines: this.lines
		};
		if (this.opts.presentation) p.openinpresentation = 1;
		return { patcher: p };
	}
	save(name) {
		const f = path.join(OUTDIR, name);
		fs.writeFileSync(f, JSON.stringify(this.toJSON(), null, '\t') + '\n', 'utf8');
		console.log('scritto', f);
	}
}

// ---------- aggiunte per questo progetto ----------
// live.gain~ verticale (striscia di mixer), in dB
Patcher.prototype.vgain = function (name, short, x, y, rect, init = 0, ch = 2) {
	const sig = new Array(ch).fill('signal');
	return this.add({ maxclass: 'live.gain~', numinlets: ch, numoutlets: ch + 3, outlettype: sig.concat(['', 'float', 'list']),
		channels: ch, orientation: 0, showname: 0, shownumber: 1, parameter_enable: 1,
		patching_rect: [x, y, 44, 140], varname: name,
		saved_attribute_attributes: { valueof: { parameter_longname: name, parameter_shortname: short, parameter_type: 0,
			parameter_mmin: -70, parameter_mmax: 6, parameter_initial_enable: 1, parameter_initial: [init],
			parameter_unitstyle: 4, parameter_modmode: 0 } } }, rect);
};
// live.numbox intero con valore iniziale
Patcher.prototype.inum = function (name, short, min, max, init, x, y, rect) {
	return this.add({ maxclass: 'live.numbox', numinlets: 1, numoutlets: 2, outlettype: ['', 'float'],
		parameter_enable: 1, patching_rect: [x, y, 44, 15], varname: name,
		saved_attribute_attributes: { valueof: { parameter_longname: name, parameter_shortname: short, parameter_type: 1,
			parameter_mmin: min, parameter_mmax: max, parameter_initial_enable: 1, parameter_initial: [init],
			parameter_unitstyle: 0, parameter_modmode: 0 } } }, rect);
};

// ---------- definizioni ----------
const CH = ['pad', 'drone', 'noise', 'rings', 'clouds', 'plaits', 'verb', 'delay'];
const CHLAB = ['Pad', 'Drone', 'Noise', 'Rings', 'Clouds', 'Plaits', 'Verb', 'Delay'];
// manopole della voce selezionata: [messaggio, nome breve, min, max, iniziale, opzioni, destinazione]
// destinazione 'gen' = gen~ della voce, 'eng' = ag_engine.js
const VOICE_PARAMS = {
	pad: [
		['cut', 'Cutoff', 20, 12000, 300, { float: true, unit: 3, exp: 3 }, 'gen'],
		['res', 'Reso', 0, 0.95, 0.25, { float: true }, 'gen'],
		['lfodepth', 'LFO Depth', 0, 4, 1.5, { float: true }, 'gen'],
		['lforate', 'LFO Rate', 0.001, 5, 0.07, { float: true, unit: 3, exp: 3 }, 'gen'],
		['wave', 'Wave', 0, 1, 0.69, { float: true }, 'eng'],
		['atk', 'Attack', 0.01, 10, 1.5, { float: true, exp: 2 }, 'gen'],
		['rel', 'Release', 0.05, 20, 4.5, { float: true, exp: 2 }, 'gen'],
		['pan', 'Pan', 0, 1, 0.35, { float: true }, 'gen']
	],
	drone: [
		['dtrans', 'Transpose', -24, 24, 0, { unit: 7 }, 'eng'],
		['glide', 'Glide', 0.01, 10, 0.7, { float: true, exp: 2 }, 'gen'],
		['detune', 'Detune', 0, 50, 7, { float: true }, 'gen'],
		['morph', 'Morph', 0.005, 5, 0.235, { float: true, unit: 3, exp: 3 }, 'gen'],
		['cut', 'Cutoff', 30, 8000, 600, { float: true, unit: 3, exp: 3 }, 'gen'],
		['res', 'Reso', 0, 0.95, 0.3, { float: true }, 'gen'],
		['mix', 'Mix', 0, 1, 0.5, { float: true }, 'gen'],
		['spread', 'Spread', 0, 1, 0.6, { float: true }, 'gen']
	],
	noise: [
		['density', 'Density', 0, 1, 1, { float: true }, 'eng'],
		['decay', 'Decay', 0.01, 4, 0.25, { float: true, exp: 2 }, 'gen'],
		['f1', 'Band 1', 40, 15000, 300, { float: true, unit: 3, exp: 3 }, 'gen'],
		['f2', 'Band 2', 40, 15000, 1200, { float: true, unit: 3, exp: 3 }, 'gen'],
		['f3', 'Band 3', 40, 15000, 5000, { float: true, unit: 3, exp: 3 }, 'gen'],
		['q', 'Q', 0.5, 20, 4, { float: true, exp: 2 }, 'gen'],
		['walk', 'Walk', 0, 1, 0.5, { float: true }, 'gen'],
		['width', 'Width', 0, 1, 0.7, { float: true }, 'gen']
	]
};
const F = (m, s, init, dest = 'gen') => [m, s, 0, 1, init, { float: true }, dest];
VOICE_PARAMS.rings = [
	['note', 'Note', 12, 72, 42, { unit: 8 }, 'gen'],
	['model', 'Model', 0, 5, 0, { enum: ['Modal', 'Sympathetic', 'String', 'FM Voice', 'Symp Quant', 'String Verb'] }, 'gen'],
	F('r_struct', 'Structure', 0.5, 'eng'), F('r_bright', 'Brightness', 0.633, 'eng'),
	F('r_damp', 'Damping', 0.589, 'eng'), F('r_pos', 'Position', 0.765, 'eng'),
	F('r_mod', 'Motion', 0.3, 'eng'), F('r_trem', 'Tremolo', 0.3, 'eng')
];
VOICE_PARAMS.clouds = [
	F('c_pos', 'Position', 0.5, 'eng'), F('size', 'Size', 0.38),
	['pitch', 'Pitch', -24, 24, 0, { unit: 7 }, 'gen'],
	F('density', 'Density', 0.7), F('texture', 'Texture', 0.45),
	F('feedback', 'Feedback', 0.3), F('reverb', 'Reverb', 0.3), F('c_walk', 'Walk', 0.5, 'eng')
];
VOICE_PARAMS.plaits = [
	['engine', 'Model', 0, 23, 0, { enum: ['VA', 'Waveshape', 'FM', 'Formant', 'Harmonic', 'Wavetable', 'Chord', 'Speech',
		'Swarm', 'Noise', 'Particle', 'String', 'Modal', 'Kick', 'Snare', 'Hihat', 'VA Filter', 'Phase Dist',
		'6-op FM 1', '6-op FM 2', '6-op FM 3', 'Terrain', 'Strings', 'Chiptune'] }, 'gen'],
	F('harmonics', 'Harmonics', 0.5), F('timbre', 'Timbre', 0.464), F('p_morph', 'Morph', 0.708, 'eng'),
	F('decay', 'Decay', 0.5), F('lpg_colour', 'Colour', 0.5),
	['p_oct', 'Octave', -2, 2, -1, {}, 'eng'], F('p_bias', 'Bias', 0.5, 'eng')
];
VOICE_PARAMS.verb = [
	F('size', 'Size', 0.7), ['decay', 'Decay', 0, 0.99, 0.6, { float: true }, 'gen'],
	['predelay', 'Predelay', 0, 250, 20, { float: true, unit: 2 }, 'gen'],
	['damp', 'Damping', 500, 16000, 5000, { float: true, unit: 3, exp: 3 }, 'gen'],
	['bandwidth', 'Tone', 500, 18000, 9000, { float: true, unit: 3, exp: 3 }, 'gen'],
	F('diffusion', 'Diffusion', 0.7), F('moddepth', 'Mod', 0.5), F('width', 'Width', 1)
];
VOICE_PARAMS.delay = [
	['time', 'Time', 0, 6, 3, { enum: ['1/16', '1/8', '1/8 dot', '1/4', '1/4 dot', '1/2', '1 bar'] }, 'gen'],
	['feedback', 'Feedback', 0, 0.95, 0.45, { float: true }, 'gen'],
	['tone', 'Tone', 300, 16000, 4000, { float: true, unit: 3, exp: 3 }, 'gen'],
	['lowcut', 'Low Cut', 20, 2000, 150, { float: true, unit: 3, exp: 3 }, 'gen'],
	F('pingpong', 'Ping-Pong', 0.7), F('offset', 'Offset', 0), F('wow', 'Wow', 0.2), F('drive', 'Drive', 0.3)
];
// mandate iniziali (al posto del Plateau e del Delay dedicati della patch VCV)
const SEND_INIT = { sa_pad: 0.2, sa_rings: 0.35, sa_clouds: 0.35, sa_plaits: 0.2, sb_plaits: 0.4, sb_noise: 0.15 };
// voci già costruite: canale -> gen~ (gli altri canali per ora sono muti)
const VOICE_GEN = { pad: 'ag_pad', drone: 'ag_drone', noise: 'ag_noise', verb: 'ag_verb', delay: 'ag_delay' };
const GEN_IN2 = ['ag_verb', 'ag_delay', 'ag_comp'];   // gen~ con ingresso audio stereo
const VB = ['rings', 'clouds', 'plaits'];   // voci con i port vb.mi (fase 3)
const HINTS = {
	play: 'Start / stop the generative engine (Launchpad: top row, button 1)',
	bpm: 'Tempo in BPM (Roto-Control Engine bank, knob 1; Launchpad: top row, buttons 3 and 4)',
	postxt: 'Position: bar and beat',
	chordtxt: 'Note set playing now and the four notes of the chord',
	layout: 'Rack = mixer strips, Orbit = generative engine in the middle (Launchpad: top row, buttons 5 and 6)',
	keys: 'Note sets A and B: click a note to turn it on or off. The engine alternates the two sets every Chord Div beats',
	stepdiv: 'The four sequencers advance every this many beats (new chord)',
	chorddiv: 'The engine switches between note set A and B every this many beats',
	swap: 'Switch note set now',
	walkrate: 'Speed of the random walk on the wavetable position',
	walkdepth: 'Depth of the random walk on the wavetable position',
	range: 'Range of the four sequencers in octaves',
	focus: 'Voice or effect on the Roto-Control Voice bank and in the Voice panel (Roto-Control: buttons 1-8; Launchpad: row 1)',
	mute: 'Mute (Launchpad: row 6)',
	solo: 'Solo (Launchpad: row 7)',
	sa: 'Send A to Verb (Roto-Control Sends bank)',
	sb: 'Send B to Delay',
	comp: 'Master compressor: 0 = off; higher = lower threshold, higher ratio, more make-up (Roto-Control Engine bank, knob 7)',
	rec: 'Record the master to recordings/AutoGen_<date>_<time>.wav (24 bit); click again to stop',
	rotopage: 'Roto-Control bank, chosen with the arrows < > on the Roto-Control',
	rotolabels: 'Knobs 1-8 of the Roto-Control on the current bank (the Roto-Control display shows fixed names)',
	lpinit: 'Launchpad Mini MK3 (port MIDIIN2/MIDIOUT2): press init after reconnecting it'
};
const GREY = [0.6, 0.6, 0.6, 1];
const AMBER = [0.9, 0.66, 0.14, 1];

// ---------- tabella dei layout ----------
// L(id, rect A, rect B, voce): rect null = nascosto in quel layout; voce >= 0 = visibile solo con quella voce
const LAYOUT = {};
let autoName = 0;
function L(P, id, a, b, v = -1) {
	const bx = P.boxes.find(x => x.box.id === id).box;
	if (!bx.varname) bx.varname = 'ui_' + (++autoName);
	bx.presentation = 1;
	bx.presentation_rect = a || b;
	if (!a || v > 0) bx.hidden = 1;
	LAYOUT[bx.varname] = [a, b, v];
	return id;
}
function writeLayoutTable() {
	const f = path.resolve(__dirname, '..', 'code', 'ag_layout.js');
	let src = fs.readFileSync(f, 'utf8');
	const body = 'const LAYOUT = {\n' + Object.entries(LAYOUT).map(([k, v]) => '\t' + JSON.stringify(k) + ': ' + JSON.stringify(v)).join(',\n') + '\n};';
	src = src.replace(/\/\/ <LAYOUT>[\s\S]*?\/\/ <\/LAYOUT>/, '// <LAYOUT>\n' + body + '\n// </LAYOUT>');
	fs.writeFileSync(f, src, 'utf8');
	console.log('scritto', f, '(' + Object.keys(LAYOUT).length + ' voci)');
}

// ---------- gen~ ----------
function gendsp(name, nout, nin = 1) {
	const code = fs.readFileSync(path.resolve(__dirname, '..', 'code', name + '.genexpr'), 'utf8');
	const boxes = [
		{ box: { id: 'obj-1', maxclass: 'codebox', code, fontface: 0, fontname: '<Monospaced>', fontsize: 12.0,
			numinlets: 1, numoutlets: nout, outlettype: new Array(nout).fill(''), patching_rect: [20, 60, 760, 640] } },
		{ box: { id: 'obj-2', maxclass: 'newobj', text: 'in 1', numinlets: 0, numoutlets: 1, outlettype: [''],
			patching_rect: [20, 20, 30, 22] } }
	];
	const lines = [{ patchline: { source: ['obj-2', 0], destination: ['obj-1', 0] } }];
	boxes[0].box.numinlets = nin;
	for (let i = 1; i < nin; i++) {
		boxes.push({ box: { id: 'obj-in' + (i + 1), maxclass: 'newobj', text: 'in ' + (i + 1), numinlets: 0, numoutlets: 1, outlettype: [''],
			patching_rect: [20 + i * 120, 20, 30, 22] } });
		lines.push({ patchline: { source: ['obj-in' + (i + 1), 0], destination: ['obj-1', i] } });
	}
	for (let o = 0; o < nout; o++) {
		boxes.push({ box: { id: 'obj-' + (3 + o), maxclass: 'newobj', text: 'out ' + (o + 1), numinlets: 1, numoutlets: 0,
			patching_rect: [20 + o * 120, 720, 40, 22] } });
		lines.push({ patchline: { source: ['obj-1', o], destination: ['obj-' + (3 + o), 0] } });
	}
	const p = { patcher: { fileversion: 1, appversion: { major: 9, minor: 0, revision: 0, architecture: 'x64', modernui: 1 },
		classnamespace: 'dsp.gen', rect: [100, 100, 820, 800], default_fontsize: 12.0, gridsize: [15.0, 15.0], boxes, lines } };
	const out = path.join(OUTDIR, name + '.gendsp');
	fs.writeFileSync(out, JSON.stringify(p, null, '\t') + '\n', 'utf8');
	console.log('scritto', out);
}

// ---------- patch di prova degli external vb.mi ----------
function mitest() {
	const P = new Patcher([100, 100, 640, 360]);
	P.comment('Mutable Instruments ports by Volker Böhm (vb.mi-dev), built for Windows: if a box is dashed, the external did not load', 20, 20, 600);
	['vb.mi.rngs~', 'vb.mi.clds~', 'vb.mi.plts~', 'vb.mi.mrbls~'].forEach((t, i) => P.obj(t, 20 + i * 140, 60));
	P.save('ag_mitest.maxpat');
}

// ---------- patch principale ----------
function main() {
	const P = new Patcher([60, 60, 1000, 500], { presentation: true });

	// ---- intestazione (uguale nei due layout) ----
	const both = (id, r) => L(P, id, r, r);
	both(P.comment('Cex_AutoGen_001', 20, 20, 160, undefined, { fontsize: 16 }), [10, 8, 160, 24]);
	const play = both(P.hint(P.name(P.ltext('play', 'Play', [20, 60, 50, 20], undefined, [0.36, 0.7, 0.3, 1]), 'play'), HINTS.play), [180, 10, 50, 20]);
	const bpm = both(P.hint(P.inum('bpm', 'BPM', 20, 300, 114, 80, 60), HINTS.bpm), [240, 12, 44, 15]);
	both(P.comment('BPM', 130, 60, 40), [286, 10, 40, 20]);
	const pos = both(P.hint(P.comment('bar 1 · beat 1', 20, 100, 140, undefined, { textcolor: GREY }), HINTS.postxt), [330, 10, 130, 20]);
	const chord = both(P.hint(P.comment('', 170, 100, 240, undefined, { textcolor: AMBER }), HINTS.chordtxt), [460, 10, 260, 20]);
	const dac = both(P.ezdac(420, 60), [820, 2, 32, 32]);
	const lay = both(P.hint(P.tab('layout', ['Rack', 'Orbit'], [480, 60, 120, 20], undefined, 0), HINTS.layout), [870, 10, 120, 20]);

	// ---- motore ----
	const eng = P.obj('v8 ag_engine.js', 20, 200);
	const met = P.obj('metro 131.58', 20, 160);
	P.link(eng, 2, met, 0); P.link(met, 0, eng, 0);
	const pre = (text, x, y, from, to, fo = 0) => { const o = P.obj('prepend ' + text, x, y); P.link(from, fo, o, 0); P.link(o, 0, to, 0); return o; };
	pre('play', 20, 130, play, eng);
	pre('bpm', 80, 130, bpm, eng);
	const rt = P.obj('route postxt chordtxt', 200, 240);
	P.link(eng, 1, rt, 0);
	const ps1 = P.obj('prepend set', 200, 270), ps2 = P.obj('prepend set', 300, 270);
	P.link(rt, 0, ps1, 0); P.link(ps1, 0, pos, 0); P.link(rt, 1, ps2, 0); P.link(ps2, 0, chord, 0);

	// ---- armonia: tastiera, divisioni, swap, walk ----
	const keys = P.hint(P.name(P.v8ui('ag_keys.js', 1, [20, 300, 420, 44]), 'keys'), HINTS.keys);
	L(P, keys, [10, 40, 420, 44], [350, 132, 420, 44]);
	P.link(eng, 1, keys, 0); P.link(keys, 0, eng, 0);
	const sd = P.hint(P.inum('stepdiv', 'Step Div', 1, 32, 8, 460, 300), HINTS.stepdiv);
	const cd = P.hint(P.inum('chorddiv', 'Chord Div', 1, 64, 16, 520, 300), HINTS.chorddiv);
	L(P, sd, [480, 42, 44, 15], [830, 134, 44, 15]);
	L(P, cd, [575, 42, 44, 15], [935, 134, 44, 15]);
	L(P, P.comment('Step', 460, 280, 40), [440, 40, 40, 20], [790, 132, 40, 20]);
	L(P, P.comment('Chord', 520, 280, 44), [530, 40, 44, 20], [885, 132, 50, 20]);
	pre('stepdiv', 460, 330, sd, eng); pre('chorddiv', 520, 330, cd, eng);
	const sw = P.hint(P.lbutton('swap', 'Swap set', [600, 300, 80, 18]), HINTS.swap);
	L(P, sw, [440, 64, 180, 18], [790, 156, 190, 18]);
	const swm = P.msg('swap', 600, 330);
	P.link(sw, 0, swm, 0); P.link(swm, 0, eng, 0);
	[['walkrate', 'Walk Rate', 0, 1, 0.278], ['walkdepth', 'Walk Depth', 0, 1, 1], ['range', 'Range', 0, 2, 1]].forEach(([n, s, lo, hi, init], j) => {
		const d = P.hint(P.dial(n, s, lo, hi, 700 + j * 50, 300, undefined, { float: true, init }), HINTS[n]);
		L(P, d, [650 + j * 54, 38, 44, 48], [350 + j * 54, 184, 44, 48]);
		pre(n, 700 + j * 50, 360, d, eng);
	});

	// ---- orbita (solo layout B) ----
	const orb = P.name(P.v8ui('ag_orbit.js', 0, [20, 360, 330, 330]), 'orbit');
	L(P, orb, null, [10, 40, 330, 330]);
	P.link(eng, 1, orb, 0);

	// ---- voci: il motore manda "<voce> <parametro> <valore>" ----
	P.obj('buffer~ ag_wt wavetable_basic.wav', 900, 160);
	const vr = P.obj('route ' + Object.keys(VOICE_GEN).concat(VB).join(' '), 900, 230);
	P.link(eng, 0, vr, 0);
	const gens = {};
	Object.entries(VOICE_GEN).forEach(([c, g], j) => {
		gens[c] = P.obj('gen~ ' + g, 900 + j * 100, 260);
		P.link(vr, j, gens[c], 0);
		if (GEN_IN2.includes(g)) P.boxes.find(b => b.box.id === gens[c]).box.numinlets = 2;
	});
	const NG = Object.keys(VOICE_GEN).length;
	// ritorni degli effetti: mandata A -> Verb, mandata B -> Delay
	[['auxa', 'verb'], ['auxb', 'delay']].forEach(([bus, c], j) => {
		const rL = P.obj('receive~ ag_' + bus + '_L', 1300 + j * 240, 200), rR = P.obj('receive~ ag_' + bus + '_R', 1420 + j * 240, 200);
		P.link(rL, 0, gens[c], 0); P.link(rR, 0, gens[c], 1);
	});
	const vin = {}, vout = {};          // ingresso dei messaggi e uscite stereo delle voci vb.mi
	const padL = gens.pad, lb3 = P.obj('loadbang', 1600, 20);
	const init = (text, x, y, to, inl = 0) => { const m = P.msg(text, x, y); P.link(lb3, 0, m, 0); P.link(m, 0, to, inl); };
	const pulse = (from, fo, x, y) => { const m = P.msg('1, 0 5', x, y), l = P.obj('line~', x, y + 30); P.link(from, fo, m, 0); P.link(m, 0, l, 0); return l; };
	// Rings: risuona sul Pad (eccitatore esterno), strum da Marbles, tremolo (Veils)
	{
		const x = 1600, y = 100;
		const inp = P.obj('*~ 0.5', x, y), rng = P.obj('vb.mi.rngs~', x, y + 120), rr = P.obj('route strum amp', x + 200, y);
		P.link(padL, 0, inp, 0); P.link(padL, 1, inp, 0); P.link(inp, 0, rng, 0);
		P.link(vr, NG, rr, 0);
		P.link(pulse(rr, 0, x + 200, y + 30), 0, rng, 7);
		const am = P.msg('$1 100', x + 300, y + 30), al = P.obj('line~', x + 300, y + 60);
		P.link(rr, 1, am, 0); P.link(am, 0, al, 0);
		P.link(rr, 2, rng, 0);
		const tL = P.obj('*~', x, y + 160), tR = P.obj('*~', x + 60, y + 160);
		P.link(rng, 0, tL, 0); P.link(rng, 1, tR, 0); P.link(al, 0, tL, 1); P.link(al, 0, tR, 1);
		init('polyphony 2', x + 400, y, rng); init('1', x + 460, y, rng, 0); init('1', x + 500, y, rng, 7);
		vin.rings = rr; vout.rings = [tL, 0, tR, 0];
	}
	// Clouds: granulare sul Pad, solo segnale elaborato
	{
		const x = 1600, y = 400;
		const cl = P.obj('vb.mi.clds~', x, y + 60);
		P.link(padL, 0, cl, 0); P.link(padL, 1, cl, 1); P.link(vr, NG + 1, cl, 0);
		init('drywet 1', x + 200, y, cl); init('spread 0.8', x + 280, y, cl); init('in_gain 0.5', x + 380, y, cl);
		vin.clouds = cl; vout.clouds = [cl, 0, cl, 1];
	}
	// Plaits: 4 voci sulle note dell'accordo, trigger da Marbles, LPG interno
	{
		const x = 1600, y = 600;
		const pr = P.obj('route trig n1 n2 n3 n4', x, y);
		P.link(vr, NG + 2, pr, 0);
		const tr = pulse(pr, 0, x, y + 30);
		const sum = P.obj('*~ 0.25', x, y + 220);
		for (let k = 0; k < 4; k++) {
			const pl = P.obj('vb.mi.plts~', x + k * 130, y + 160);
			const pn = P.obj('prepend note', x + 100 + k * 90, y + 100);
			P.link(pr, k + 1, pn, 0); P.link(pn, 0, pl, 0); P.link(pr, 5, pl, 0);
			P.link(tr, 0, pl, 6); P.link(pl, 0, sum, 0);
			init('1', x + 600 + k * 30, y, pl, 6);
		}
		vin.plaits = pr; vout.plaits = [sum, 0, sum, 0];
	}

	// ---- selezione voce / effetto e manopole della voce ----
	const focus = P.hint(P.tab('focus', CHLAB, [900, 60, 600, 20], undefined, 0), HINTS.focus);
	L(P, focus, [10, 96, 856, 20], [350, 40, 640, 20]);
	const lscript = P.obj('v8 ag_layout.js', 480, 160);
	pre('layout', 480, 130, lay, lscript);
	pre('voice', 900, 100, focus, lscript);
	CH.forEach((c, v) => {
		const params = VOICE_PARAMS[c];
		if (!params) {
			const t = c === 'verb' || c === 'delay' ? 'arrives with the effects (phase 4)' : 'arrives in a later phase';
			L(P, P.comment(CHLAB[v] + ': ' + t, 1500, 60 + v * 24, 300, undefined, { textcolor: GREY }),
				[20, 400, 400, 20], [360, 86, 400, 20], v);
			return;
		}
		params.forEach(([m, s, lo, hi, init, opts, dest], k) => {
			const d = P.dial('p_' + c + '_' + (k + 1), s, lo, hi, 1100 + k * 60, 160 + v * 120, undefined, Object.assign({ init }, opts));
			L(P, d, [20 + k * 64, 392, 44, 48], [356 + k * 80, 68, 44, 48], v);
			pre(m, 1100 + k * 60, 220 + v * 120, d, dest === 'gen' ? (gens[c] || vin[c]) : eng);
		});
	});

	// ---- mixer: 8 canali stereo -> bus master; mandate A (Verb) e B (Delay) delle voci ----
	const mix = P.obj('v8 ag_mix.js', 20, 760);
	const mr = P.obj('route 0 1 2 3 4 5 6 7', 20, 790);
	P.link(mix, 0, mr, 0);
	CH.forEach((c, i) => {
		const x = 20 + i * 150, y = 820, xa = 10 + i * 108, xb = 350 + i * 70;
		const isVoice = i < 6;
		L(P, P.panel([x, y + 400, 100, 100]), [xa, 120, 100, 254], null);
		L(P, P.comment(CHLAB[i], x, y + 520, 66, undefined, { textcolor: GREY }), null, [xb, 244, 66, 18]);
		const g = P.hint(P.vgain('vol_' + c, CHLAB[i], x, y, undefined, isVoice ? -6 : 0), CHLAB[i] + ' volume (Roto-Control Mixer bank, knob ' + (i + 1) + ')');
		L(P, g, [xa + 28, 176, 44, 160], [xb + 11, 262, 44, 80]);
		const mu = P.hint(P.ltext('mute_' + c, 'M', [x, y + 150, 30, 18], undefined, [0.85, 0.3, 0.2, 1]), HINTS.mute);
		const so = P.hint(P.ltext('solo_' + c, 'S', [x + 34, y + 150, 30, 18], undefined, AMBER), HINTS.solo);
		L(P, mu, [xa + 8, 346, 40, 18], [xb, 346, 32, 16]);
		L(P, so, [xa + 52, 346, 40, 18], [xb + 34, 346, 32, 16]);
		pre('mute ' + i, x, y + 180, mu, mix); pre('solo ' + i, x + 70, y + 180, so, mix);
		// guadagno di mute / solo
		const lm = P.msg('$1 20', x, y + 220), ln = P.obj('line~', x, y + 250);
		P.link(mr, i, lm, 0); P.link(lm, 0, ln, 0);
		const mL = P.obj('*~', x, y + 290), mR = P.obj('*~', x + 50, y + 290);
		P.link(g, 0, mL, 0); P.link(g, 1, mR, 0); P.link(ln, 0, mL, 1); P.link(ln, 0, mR, 1);
		const bL = P.obj('send~ ag_bus_L', x, y + 330), bR = P.obj('send~ ag_bus_R', x + 50, y + 360);
		P.link(mL, 0, bL, 0); P.link(mR, 0, bR, 0);
		if (gens[c]) { P.link(gens[c], 0, g, 0); P.link(gens[c], 1, g, 1); }
		if (vout[c]) { P.link(vout[c][0], vout[c][1], g, 0); P.link(vout[c][2], vout[c][3], g, 1); }
		if (!isVoice) return;
		[['sa', 'Send A', 'auxa'], ['sb', 'Send B', 'auxb']].forEach(([n, s, bus], j) => {
			const d = P.hint(P.dial(n + '_' + c, s, 0, 1, x + j * 50, y - 60, undefined, { float: true, init: SEND_INIT[n + '_' + c] || 0 }), HINTS[n]);
			L(P, d, [xa + 4 + j * 48, 124, 44, 48], null);
			const sL = P.obj('*~', x + j * 60, y + 390), sR = P.obj('*~', x + 30 + j * 60, y + 390);
			P.link(mL, 0, sL, 0); P.link(mR, 0, sR, 0); P.link(d, 0, sL, 1); P.link(d, 0, sR, 1);
			const oL = P.obj('send~ ag_' + bus + '_L', x + j * 60, y + 420), oR = P.obj('send~ ag_' + bus + '_R', x + j * 60, y + 450);
			P.link(sL, 0, oL, 0); P.link(sR, 0, oR, 0);
		});
	});
	// master
	L(P, P.panel([1300, 1220, 100, 100]), [874, 96, 116, 278], null);
	L(P, P.comment('Master', 1300, 1340, 66, undefined, { textcolor: GREY }), [904, 98, 60, 20], [910, 244, 66, 18]);
	const rL = P.obj('receive~ ag_bus_L', 1300, 820), rR = P.obj('receive~ ag_bus_R', 1420, 820);
	const mg = P.hint(P.vgain('vol_master', 'Master', 1300, 860, undefined, -6), 'Master volume (Roto-Control Engine bank, knob 8)');
	L(P, mg, [940, 126, 44, 238], [921, 262, 44, 100]);
	// compressore del master (gen~), poi volume, uscita e registrazione
	const cg = P.obj('gen~ ag_comp', 1300, 840);
	P.boxes.find(b => b.box.id === cg).box.numinlets = 2;
	P.link(rL, 0, cg, 0); P.link(rR, 0, cg, 1);
	P.link(cg, 0, mg, 0); P.link(cg, 1, mg, 1);
	P.link(mg, 0, dac, 0); P.link(mg, 1, dac, 1);
	const cdial = P.hint(P.dial('comp', 'Comp', 0, 1, 1460, 840, undefined, { float: true, init: 0.3 }), HINTS.comp);
	L(P, cdial, [880, 126, 44, 48], [530, 184, 44, 48]);
	pre('comp', 1460, 900, cdial, cg);
	const rec = both(P.hint(P.ltext('rec', 'Rec', [1600, 840, 40, 20], undefined, [0.85, 0.3, 0.2, 1]), HINTS.rec), [762, 10, 50, 20]);
	const rs = P.obj('v8 ag_rec.js', 1600, 870), sf = P.obj('sfrecord~ 2', 1600, 940);
	P.link(rec, 0, rs, 0); P.link(rs, 0, sf, 0); P.link(mg, 0, sf, 0); P.link(mg, 1, sf, 1);
	const rname = P.comment('', 1700, 900, 300); P.link(rs, 1, rname, 0);
	// pannelli del layout B
	L(P, P.panel([1500, 1220, 100, 100]), null, [345, 124, 650, 116]);
	L(P, P.panel([1500, 1340, 100, 100]), null, [345, 240, 650, 130]);
	// pannello della voce nel layout A
	L(P, P.panel([1500, 1460, 100, 100]), [10, 384, 980, 64], null);

	// ---- Launchpad Mini MK3 ----
	const lp = P.obj('v8 ag_launchpad.js', 20, 1400);
	const lpin = P.obj('midiin @name MIDIIN2', 20, 1360), lpout = P.obj('midiout @name MIDIOUT2', 20, 1440);
	P.link(eng, 1, lp, 0); P.link(lpin, 0, lp, 1); P.link(lp, 0, lpout, 0); P.link(lp, 1, eng, 0);
	const lpinit = P.hint(P.msg('init', 200, 1360), HINTS.lpinit);
	L(P, lpinit, [10, 458, 40, 22], [10, 382, 40, 22]);
	L(P, P.comment('Launchpad Mini MK3', 260, 1360, 140, undefined, { textcolor: GREY }), [54, 459, 140, 20], [54, 383, 140, 20]);
	P.link(lpinit, 0, lp, 0);
	const lb = P.obj('loadbang', 200, 1300), ld = P.obj('delay 500', 200, 1330);
	P.link(lb, 0, ld, 0); P.link(ld, 0, lpinit, 0);
	const cb = P.obj('closebang', 400, 1300), rel = P.msg('release', 400, 1330);
	P.link(cb, 0, rel, 0); P.link(rel, 0, lp, 0);

	// ---- Roto-Control ----
	const ro = P.obj('v8 ag_roto.js', 520, 1400);
	const roin = P.obj('midiin @name Roto-Control', 520, 1360), roout = P.obj('midiout @name Roto-Control', 520, 1440);
	P.link(roin, 0, ro, 1); P.link(ro, 0, roout, 0); P.link(rel, 0, ro, 0);
	L(P, P.comment('Roto-Control', 680, 1330, 90), [200, 459, 90, 20], [200, 383, 90, 20]);
	const rpage = P.hint(P.tab('rotopage', ['Mixer', 'Voice', 'Sends', 'Engine'], [680, 1360, 220, 20], undefined, 0), HINTS.rotopage);
	L(P, rpage, [290, 459, 220, 20], [290, 383, 220, 20]);
	pre('page', 680, 1390, rpage, ro);
	const rlab = P.hint(P.comment('', 520, 1480, 500, undefined, { textcolor: GREY }), HINTS.rotolabels);
	L(P, rlab, [520, 459, 470, 34], [520, 383, 470, 34]);
	P.boxes.find(x => x.box.id === rlab).box.linecount = 2;
	P.link(ro, 2, rlab, 0);

	P.save('Cex_AutoGen_001.maxpat');
}

Object.values(VOICE_GEN).concat('ag_comp').forEach(g => gendsp(g, 2, GEN_IN2.includes(g) ? 2 : 1));
mitest();
main();
writeLayoutTable();
