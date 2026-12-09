// ag_mix.js - Cex_AutoGen_001
// Mute e solo del mixer (oggetto [v8]): dai pulsanti mute_<ch> e solo_<ch> calcola il guadagno di ogni canale.
// Un canale suona se non è in mute e, quando almeno un canale è in solo, se è in solo anche lui.
// Inlet 0: mute <ch> <0|1> | solo <ch> <0|1>      (ch = 0..7: Pad Drone Noise Rings Clouds Plaits Verb Delay)
// Outlet 0: <ch> <0|1> verso [route 0 1 ... 7] -> [line~] di ogni canale

autowatch = 1;
inlets = 1;
outlets = 1;

const N = 8;
const muted = new Array(N).fill(0), soloed = new Array(N).fill(0);
const sent = new Array(N).fill(-1);

function update() {
	const any = soloed.some(x => x);
	for (let c = 0; c < N; c++) {
		const g = !muted[c] && (!any || soloed[c]) ? 1 : 0;
		if (g !== sent[c]) { sent[c] = g; outlet(0, c, g); }
	}
}
function anything() {
	const a = arrayfromargs(arguments);
	const c = Math.round(a[0]);
	if (c < 0 || c >= N) return;
	if (messagename === "mute") muted[c] = a[1] ? 1 : 0;
	else if (messagename === "solo") soloed[c] = a[1] ? 1 : 0;
	else return;
	update();
}
function loadbang() { update(); }
