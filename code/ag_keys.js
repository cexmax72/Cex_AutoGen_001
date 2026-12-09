// ag_keys.js - Cex_AutoGen_001
// Tastiera dei due insiemi di note (oggetto [v8ui]): riga A in alto, riga B in basso, 12 note per riga.
// Clic su una nota = la accende o la spegne. L'insieme che suona adesso ha l'etichetta evidenziata.
// Inlet 0: i messaggi dell'outlet 1 di ag_engine.js (usa sets, set)
// Outlet 0: toggle <0|1> <0..11> verso ag_engine.js

autowatch = 1;
inlets = 1;
outlets = 1;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

const NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
const BLACK = [0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0];
let keySets = [new Array(12).fill(0), new Array(12).fill(0)], active = 0;
const LW = 44;   // larghezza delle etichette Set A / Set B

function geom() {
	const w = box.rect[2] - box.rect[0], h = box.rect[3] - box.rect[1];
	return { w, h, kw: (w - LW) / 12, rh: h / 2 };
}
function paint() {
	const g = mgraphics, { w, h, kw, rh } = geom();
	g.select_font_face("Arial");
	g.set_font_size(10);
	for (let s = 0; s < 2; s++) {
		const y = s * rh;
		g.set_source_rgba(s === active ? 0.9 : 0.25, s === active ? 0.66 : 0.25, s === active ? 0.14 : 0.25, 1);
		g.rectangle(1, y + 1, LW - 4, rh - 2);
		g.fill();
		g.set_source_rgba(s === active ? 0.23 : 0.8, s === active ? 0.16 : 0.8, s === active ? 0.02 : 0.8, 1);
		g.move_to(6, y + rh / 2 + 4);
		g.show_text("Set " + "AB"[s]);
		for (let k = 0; k < 12; k++) {
			const x = LW + k * kw, on = keySets[s][k];
			if (on) g.set_source_rgba(0.9, 0.66, 0.14, s === active ? 1 : 0.55);
			else if (BLACK[k]) g.set_source_rgba(0.2, 0.2, 0.2, 1);
			else g.set_source_rgba(0.32, 0.32, 0.32, 1);
			g.rectangle(x + 1, y + 1, kw - 2, rh - 2);
			g.fill();
			g.set_source_rgba(on ? 0.23 : 0.75, on ? 0.16 : 0.75, on ? 0.02 : 0.75, 1);
			const m = g.text_measure(NAMES[k]);
			g.move_to(x + (kw - m[0]) / 2, y + rh / 2 + 4);
			g.show_text(NAMES[k]);
		}
	}
}
function onclick(x, y) {
	const { kw, rh } = geom();
	if (x < LW) return;
	const s = y < rh ? 0 : 1, k = Math.floor((x - LW) / kw);
	if (k >= 0 && k < 12) outlet(0, "toggle", s, k);
}
function anything() {
	const a = arrayfromargs(arguments);
	if (messagename === "sets" && a.length >= 24) { keySets = [a.slice(0, 12), a.slice(12, 24)]; mgraphics.redraw(); }
	else if (messagename === "set") { active = a[0] ? 1 : 0; mgraphics.redraw(); }
}
function onresize() { mgraphics.redraw(); }
