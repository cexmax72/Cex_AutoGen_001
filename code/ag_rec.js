// ag_rec.js - Cex_AutoGen_001
// Registrazione del master (oggetto [v8]) verso [sfrecord~ 2].
// Inlet 0: 1 = inizia, 0 = ferma. Ogni registrazione è un file nuovo:
//   <cartella del progetto>/recordings/AutoGen_AAAAMMGG_HHMMSS.wav  (WAV 24 bit stereo)
// Outlet 0: messaggi per [sfrecord~]. Outlet 1: testo per il commento accanto al pulsante Rec.

autowatch = 1;
inlets = 1;
outlets = 2;

let recording = false;
const hostP = this.patcher;

const pad = n => (n < 10 ? "0" : "") + n;
function folder() {
	// la patch sta in <progetto>/patchers: la cartella recordings è accanto
	const f = String(hostP.filepath || "").replace(/\\/g, "/");
	const i = f.lastIndexOf("/patchers/");
	return i >= 0 ? f.slice(0, i) + "/recordings" : null;
}
function msg_int(v) {
	if (v && !recording) {
		const dir = folder();
		if (!dir) { post("ag_rec: save the patch inside the project first\n"); outlet(1, "set", "no folder"); return; }
		const d = new Date();
		const name = "AutoGen_" + d.getFullYear() + pad(d.getMonth() + 1) + pad(d.getDate()) + "_" +
			pad(d.getHours()) + pad(d.getMinutes()) + pad(d.getSeconds()) + ".wav";
		outlet(0, "samptype", "int24");
		outlet(0, "open", dir + "/" + name);
		outlet(0, 1);
		recording = true;
		outlet(1, "set", name);
	} else if (!v && recording) {
		outlet(0, 0);
		recording = false;
	}
}
function msg_float(v) { msg_int(v ? 1 : 0); }
