# Cex_AutoGen_001 — documento di progetto

Diario e decisioni del progetto. Per l'uso vedi `README.md`.

## Origine: la patch VCV

`regenera_patch.vcv` (VCV Rack 2.0.6): 83 moduli, 191 cavi, clock Impromptu Clocked a 114 BPM, mixer MindMeld MixMaster a 16 canali con AuxExpander (aux A → Valley Plateau, aux B → MSM DualDelay), master → Bogaudio Pressor → uscita audio e VCV Recorder.

| Catena VCV | In Max | Fase |
|---|---|---|
| Clocked → 4 Bogaudio AddrSeq (2, 7, 5, 4 passi) → Octave −1/+1 → Merge → 2 Quantizer (D E G A, C F G A) → SequentialSwitch → VCO2 poly (wavetable "Basic") → VCA (Rampage) → VCF | `ag_engine.js` + `ag_pad.gendsp` (voce Pad) | 1 |
| 2 EvenVCO + SlewLimiter + Pulsars → Mix4 | voce Drone | 2 |
| Noise → 3 LVCF → HexmixVCA aperto da Rampage / Muxlicer / Mex | voce Noise | 2 |
| Mono → Shelves → Rings (poly 2, Marbles per le note, Stages per gli inviluppi) → Veils → Plateau | voce Rings con `vb.mi.rngs~` | 3 |
| Shelves → Clouds (blend mode 2) → Feline | voce Clouds con `vb.mi.clds~` | 3 |
| Plaits (modello 0) → PolyLPG → VCA → Delay | voce Plaits con `vb.mi.plts~` | 3 |
| Plateau, DualDelay, Pressor, Recorder | Verb (Dattorro in gen~), Delay, Comp, registrazione | 4 |
| 3 Bogaudio Walk, 4 LLFO, Blinds, ABC | random walk e LFO nelle voci | 1-3 |

### Tempi del clock

Dal sorgente di Clocked (`ClockedCommon.hpp`, tabella `ratioValues`): l'uscita clk1 (manopola −9) divide per 8, clk2 (−17) divide per 16. Quindi i sequencer avanzano ogni 8 battiti e l'insieme di note cambia ogni 16 battiti. In Max: **Step Div = 8**, **Chord Div = 16**.

### Sequencer

Valori dei passi (in volt, ±1 V = ±1 ottava), direzione e passo iniziale presi dai parametri dei quattro AddrSeq. Il secondo e il quarto hanno passi da 7 e 4, il terzo è un'ottava sotto, il quarto un'ottava sopra. La quantizzazione sceglie la nota accesa più vicina (a parità, quella sotto).

## Decisioni

- **Port di Volker Böhm** (vb.mi-dev) per Rings, Clouds, Plaits, Marbles: compilati su Windows con VS 2022 Build Tools. Gli `.mxe64` sono esclusi da git; il README spiega come ricompilarli.
- **Due layout con switch** (richiesta dell'utente, 09/12/2026): A = Rack (strisce di mixer), B = Orbit (motore al centro). Gli stessi oggetti cambiano `presentation_rect` e `hidden` (script `ag_layout.js`), così valori, preset e controller non cambiano. La tabella delle posizioni la scrive il generatore.
- **Controller sempre considerati** per il mapping: banchi del Roto-Control con nomi fissi sempre veri (Mixer, Sends, Engine); solo il banco Voice cambia con la selezione, e i nomi veri sono nella patch.
- **Voce Drone**: la sequenza del Muxlicer (8 valori dei cursori) è letta da due voci a 4 passi di distanza, invece di ricostruire Muxlicer, ABC e Bool; avanza ogni 2 × Step Div (il Muxlicer ha il clock diviso per 2). Base C1 e C2 al posto delle ottave −5 e −3 di EvenVCO, che darebbero 8 e 32 Hz.
- **Voce Noise**: i pattern dei Mex sono fissi (0 = niente, 1 = colpo, 2 = accento); Density aggiunge casualità. I colori di rumore approssimano le uscite usate del Noise Plethora.
- **Fase 3, Rings e Clouds sul Pad**: come nella patch VCV elaborano il suono del Pad (senza Shelves). Rings usa l'eccitatore esterno, 2 voci, nota fissa (manopola Note).
- **Marbles** ridotto alla sua funzione nella patch: modo T complementare a ottavi, cioè a ogni ottavo o trigger a Plaits (T3, con nuovo Y sul morph) o strum a Rings (T1). Bias = probabilità.
- **Stages** come 4 inviluppi in loop lenti (triangolari) su structure, brightness, damping, position di Rings; **Veils** come tremolo a 0.13 Hz. Calcolati nel motore a ogni sedicesimo e mandati come messaggi.
- **Plaits** a 4 istanze (una per nota dell'accordo, come la polifonia a 4 canali della patch VCV), LPG interno di Plaits al posto di PolyLPG.
- **External su disco locale**: con i `.mxe64` nel progetto su X: (rete) Max andava in crash all'accensione dell'audio (0xC0000006 / 0xC00000C4, errore di lettura dalla rete). Ora sono nel package `Documenti/Max 9/Packages/vb.mi`.
- **Voce Pad**: 4 oscillatori monofonici invece di un VCO2 polifonico; inviluppi con tempi leggermente diversi per voce, al posto delle 4 rampe di Rampage.
- **GenExpr**: le funzioni con `History` dentro non compilavano ("function definitions must precede all statements", poi "failed to compile genpatcher"). Le 4 voci ora sono scritte per esteso.
- Le variabili globali degli script `[v8]` non hanno lo stesso nome di un messaggio (es. `bpmV` e non `bpm`), sennò v8 prova a chiamarle.

## Diario

### 09/12/2026 — fase 1

- Analisi della patch VCV ed estrazione della wavetable.
- Compilati `vb.mi.rngs~`, `vb.mi.clds~`, `vb.mi.plts~`, `vb.mi.mrbls~` (vb.mi-dev cd3a5c9): si caricano in Max 9.2.2.
- Due mockup dell'interfaccia (Rack, Orbit); scelti tutti e due, con switch.
- Fatti: motore, voce Pad, mixer a 8 canali con mandate, layout A/B, Roto-Control e Launchpad.
- Provato in Max 9.2.2: console senza errori, il Pad suona fino al master, cambio accordo ogni 8 battiti e insieme ogni 16, selezione voce e switch dei layout funzionano. Launchpad e Roto-Control non provati con l'hardware collegato.

### 09/12/2026 — fase 2

- Voci Drone e Noise in gen~, con note e colpi dal motore. Il motore ora manda `<voce> <parametro> <valore>` e la patch smista con `[route pad drone noise]`.
- Le voci partono a −6 dB: con tre voci a 0 dB il master era già vicino al massimo.
- Provato in Max 9.2.2: console senza errori, le tre voci suonano fino al master, le manopole di Drone e Noise compaiono selezionando la voce.

### 09/12/2026 — fase 3

- Voci Rings, Clouds e Plaits con i port vb.mi; nel motore Marbles, Stages, Veils e il random walk di Clouds.
- Primo test: Max in crash all'accensione dell'audio. Causa: external letti dal disco di rete. Spostati nel package locale `vb.mi`: risolto.
- Provato in Max 9.2.2: console senza errori, le sei voci suonano fino al master, CPU intorno al 5-6%.
- README riscritto in modo più dettagliato, con stato del progetto e screenshot dei due layout (`media/ui_rack.jpg`, `media/ui_orbit.jpg`).

### 10/12/2026 — fase 4

- **Verb**: plate di Dattorro in gen~ (`ag_verb.genexpr`), lunghezze originali a 29761 Hz riscalate su samplerate e Size; nomi `mod` e `diff` evitati perché sono operatori di gen. Sostituisce i due Plateau (mandata A aperta su Rings e Clouds).
- **Delay**: stereo a tempo in gen~ (`ag_delay.genexpr`); il motore manda `delay bpm` a ogni cambio di tempo. Sostituisce il Delay dedicato a Plaits (mandata B aperta su Plaits).
- **Comp**: compressore stereo collegato in gen~ (`ag_comp.genexpr`) con una sola manopola, più limitatore morbido a −1 dBFS.
- **Rec**: `ag_rec.js` + `sfrecord~ 2`, file in `recordings/` (WAV 24 bit, esclusi da git).
- Roto-Control: Verb Size e Verb Decay del banco Sends puntano alle manopole 1 e 2 del Verb (`p_verb_1`, `p_verb_2`).
- Provato in Max 9.2.2: console senza errori, CPU 7-8%, registrazione di prova di 6 s con picco −7,7 dBFS. Screenshot aggiornati.
- Prova dei controller con l'hardware collegato: Launchpad (LED dopo init, Play, selezione voce, mute, cambio layout) e Roto-Control (display, banchi Mixer e Voice, pulsanti, manopole motorizzate) tutto ok, nessuna correzione.
