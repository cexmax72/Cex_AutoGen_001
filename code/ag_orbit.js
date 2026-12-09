// ag_orbit.js - Cex_AutoGen_001
// Vista Orbit (oggetto [v8ui]): i 4 sequencer come anelli concentrici con il passo corrente,
// al centro le note dell'accordo e l'insieme di note attivo.
// Inlet 0: i messaggi dell'outlet 1 di ag_engine.js (usa seq, chordtxt, set)

autowatch = 1;
inlets = 1;
outlets = 0;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

const COL = [[0.5, 0.47, 0.87], [0.36, 0.79, 0.65], [0.94, 0.62, 0.15], [0.94, 0.6, 0.48]];
const rings = [[0, 2], [0, 7], [0, 5], [0, 4]];
let notes = "", setName = "Set A";

function paint() {
	const g = mgraphics;
	const w = box.rect[2] - box.rect[0], h = box.rect[3] - box.rect[1];
	const cx = w / 2, cy = h / 2, R = Math.min(w, h) / 2 - 12;
	g.set_source_rgba(0.16, 0.16, 0.17, 1);
	g.rectangle(0, 0, w, h);
	g.fill();
	for (let i = 0; i < 4; i++) {
		const r = R * (1 - i * 0.22), [st, n] = rings[i], c = COL[i];
		g.set_line_width(2);
		g.set_source_rgba(c[0], c[1], c[2], 0.35);
		g.ellipse(cx - r, cy - r, 2 * r, 2 * r);
		g.stroke();
		for (let k = 0; k < n; k++) {
			const a = -Math.PI / 2 + k * 2 * Math.PI / n;
			const x = cx + r * Math.cos(a), y = cy + r * Math.sin(a);
			const on = k === st, d = on ? 7 : 3;
			g.set_source_rgba(c[0], c[1], c[2], on ? 1 : 0.6);
			g.ellipse(x - d, y - d, 2 * d, 2 * d);
			g.fill();
		}
	}
	g.set_source_rgba(0.87, 0.87, 0.87, 1);
	g.select_font_face("Arial");
	g.set_font_size(15);
	let m = g.text_measure(notes);
	g.move_to(cx - m[0] / 2, cy + 2);
	g.show_text(notes);
	g.set_source_rgba(0.6, 0.6, 0.6, 1);
	g.set_font_size(11);
	m = g.text_measure(setName);
	g.move_to(cx - m[0] / 2, cy + 18);
	g.show_text(setName);
}

function anything() {
	const a = arrayfromargs(arguments);
	if (messagename === "seq") { const i = a[0]; if (rings[i]) { rings[i] = [a[1], a[2]]; mgraphics.redraw(); } }
	else if (messagename === "chordtxt") {
		const t = a.join(" ").split(" · ");
		setName = t[0] || ""; notes = t[1] || "";
		mgraphics.redraw();
	}
}
function onresize() { mgraphics.redraw(); }
