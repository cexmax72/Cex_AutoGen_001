// genera_roto_setup.js - Cex_AutoGen_001
// Crea data/roto_setup.json, il setup MIDI del Roto-Control da importare in ROTO-SETUP (File > Import).
// Uso:  node genera_roto_setup.js
// I 4 banchi (1-8, 9-16, 17-24, 25-32, scelti con le frecce < >) sono Mixer, Voice, Sends, Engine.
// Ogni banco ha gli stessi CC (manopole 70-77, pulsanti 80-87) su un canale diverso: banco 1 = canale 16,
// banco 2 = 15, banco 3 = 14, banco 4 = 13. Dal canale code/ag_roto.js capisce il banco.
// I pulsanti selezionano Pad .. Plaits, Verb, Delay in tutti i banchi.
'use strict';
const fs = require('fs');
const path = require('path');

const CH = 16, KNOBCC = 70, BTNCC = 80;
// nomi sul display: fissi e sempre veri, tranne il banco Voice (i nomi veri sono nella patch)
const NAMES = [
	['Pad', 'Drone', 'Noise', 'Rings', 'Clouds', 'Plaits', 'Verb', 'Delay'],
	['Voice 1', 'Voice 2', 'Voice 3', 'Voice 4', 'Voice 5', 'Voice 6', 'Voice 7', 'Voice 8'],
	['Snd Pad', 'Snd Drone', 'Snd Noise', 'Snd Rings', 'Snd Cloud', 'Snd Plaits', 'Verb Size', 'Verb Decay'],
	['BPM', 'Step Div', 'Chord Div', 'Walk Rate', 'Walk Depth', 'Range', 'Comp', 'Master']
];
const BTN = ['Pad', 'Drone', 'Noise', 'Rings', 'Clouds', 'Plaits', 'Verb', 'Delay'];
const empty = () => new Array(16).fill('');
const knobs = [], buttons = [];
for (let b = 0; b < 4; b++) {
	for (let k = 0; k < 8; k++) {
		knobs.push({ controlIndex: b * 8 + k, controlMode: 0, controlChannel: CH - b, controlParam: KNOBCC + k, nrpnAddress: 0,
			minValue: 0, maxValue: 127, controlName: NAMES[b][k], colorScheme: 1, hapticMode: 0,
			hapticIndent1: 255, hapticIndent2: 255, hapticSteps: 0, stepNames: empty() });
		buttons.push({ controlIndex: b * 8 + k, controlMode: 0, controlChannel: CH - b, controlParam: BTNCC + k, nrpnAddress: 65535,
			minValue: 0, maxValue: 127, controlName: BTN[k], colorScheme: 1, ledOnColor: 14, ledOffColor: 70,
			hapticMode: 0, hapticSteps: 0, stepNames: empty() });
	}
}
const setup = { version: 1, type: 'MIDI', name: 'AUTOGEN 01', index: 0, knobs, buttons };
const out = path.resolve(__dirname, '..', 'data', 'roto_setup.json');
fs.writeFileSync(out, JSON.stringify(setup, null, 4) + '\n');
console.log('scritto', out);
