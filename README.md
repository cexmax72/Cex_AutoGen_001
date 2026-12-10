# Cex_AutoGen_001

Patch generativa in **Max 9** (Cycling '74), ricostruita a partire da una patch di VCV Rack 2 (`regenera_patch.vcv`, 83 moduli e 191 cavi). Suona da sola. Un clock a 114 BPM fa avanzare quattro sequencer, e gli accordi passano tra due insiemi di note. Sei voci finiscono in un mixer a 8 canali: wavetable, drone, rumore e tre moduli di Mutable Instruments (Rings, Clouds, Plaits). Due mandate vanno a un riverbero plate e a un delay a tempo; sul master ci sono un compressore e la registrazione su file.

Le voci di Mutable Instruments usano i port per Max di **Volker Böhm** ([vb.mi-dev](https://github.com/v7b1/vb.mi-dev)), compilati per Windows (vedi [Installare gli external vb.mi](#installare-gli-external-vbmi)). L'interfaccia è in inglese ed è pensata per due controller: **Novation Launchpad Mini MK3** e **Melbourne Instruments Roto-Control**.

![Layout Rack](media/ui_rack.jpg)

## Stato del progetto

Il progetto si costruisce in quattro fasi, tutte fatte. Ultimo aggiornamento: 10/12/2026.

| Fase | Contenuto | Stato |
|---|---|---|
| 1 | Clock, 4 sequencer, insiemi di note A/B, voce **Pad** a wavetable, mixer, layout Rack/Orbit, Roto-Control e Launchpad | fatto, provato in Max |
| 2 | Voce **Drone** (2 oscillatori gravi con morphing) e voce **Noise** (tre rumori filtrati a ritmo) | fatto, provato in Max |
| 3 | Voci **Rings**, **Clouds** e **Plaits** con i port vb.mi; logica di Marbles e Stages nel motore | fatto, provato in Max |
| 4 | **Verb** (plate di Dattorro in gen~), **Delay** a tempo, compressore sul master, registrazione | fatto, provato in Max |

Cosa funziona oggi:

- Tutte e sei le voci, il Verb e il Delay suonano fino al master. La console di Max non dà errori e la CPU è intorno al 7-8% (Max 9.2.2, Windows 11).
- Il pulsante **Rec** registra il master: provato, il file è un WAV stereo a 24 bit.
- Launchpad Mini MK3 e Roto-Control provati con l'hardware collegato (10/12/2026): griglia e LED, Play, selezione voce, mute, cambio layout, display del Roto-Control, manopole dei banchi Mixer e Voice, pulsanti, manopole motorizzate che seguono il mouse.

## Come funziona

```mermaid
flowchart LR
  clk[Clock 114 BPM] --> eng[ag_engine.js]
  eng -- accordi --> pad[Pad wavetable]
  eng -- note --> drone[Drone]
  eng -- colpi a ottavi --> noise[Noise]
  eng -- strum --> rings[Rings]
  eng -- note e trigger --> plaits[Plaits x4]
  pad -- audio --> rings
  pad -- audio --> clouds[Clouds]
  pad & drone & noise & rings & clouds & plaits --> mix[Mixer 8 canali]
  mix -- Send A --> verb[Verb plate]
  mix -- Send B --> dly[Delay]
  verb & dly --> mix
  mix --> comp[Compressore] --> master[Master] --> out[Uscita audio]
  master --> rec[Rec: file WAV]
```

Ogni sedicesimo, il motore (`code/ag_engine.js`):

| Ogni | Cosa succede | Da quale modulo VCV |
|---|---|---|
| sedicesimo | random walk sulla wavetable del Pad e sulla position di Clouds; movimenti lenti dei parametri di Rings e tremolo | Bogaudio Walk, Stages, Veils |
| ottavo | colpi del Noise secondo due pattern di 8 passi; Marbles sceglie a caso se suona Plaits o se Rings fa lo strum | Mex, Rampage, Marbles |
| Step Div battiti (8) | i 4 sequencer avanzano: accordo nuovo per Pad e Plaits | Clocked clk1, 4 AddrSeq |
| 2 × Step Div battiti (16) | il Drone passa al passo successivo | Muxlicer |
| Chord Div battiti (16) | l'insieme di note passa da A (D E G A) a B (C F G A) e viceversa | 2 Quantizer + SequentialSwitch |

Le note di tutte le voci intonate sono quantizzate sull'insieme attivo: tutto resta nella stessa armonia.

## Requisiti

- Max 9.x (oggetti `[v8]`, `[v8ui]`, `gen~`). Provato con Max 9.2.2 su Windows 11.
- Gli external `vb.mi.rngs~`, `vb.mi.clds~`, `vb.mi.plts~` (e `vb.mi.mrbls~` per la prova) in un package di Max su disco locale. Non sono nel repository.
- Opzionale: Launchpad Mini MK3 e Roto-Control.
- Opzionale: Node.js, solo per rigenerare le patch con `other/genera_patch.js`.

### Installare gli external vb.mi

I port di Volker Böhm escono già compilati solo per macOS: su Windows vanno compilati. Il codice è sotto licenza MIT, e anche quello di Mutable Instruments (Emilie Gillet).

1. Servono Visual Studio 2022 (anche solo Build Tools, con C++) e CMake (quello incluso in Visual Studio va bene).
2. Clona il repository con i sottomoduli: `git clone --recursive https://github.com/v7b1/vb.mi-dev`.
3. Compila libsamplerate: in `source/libs/libsamplerate` crea `build`, poi `cmake -DLIBSAMPLERATE_EXAMPLES=OFF -DBUILD_TESTING=OFF ..` e `cmake --build . --config Release`.
4. Nella radice crea `build`, poi `cmake -G "Visual Studio 17 2022" -A x64 ..` e compila solo i quattro che servono:
   `cmake --build . --config Release --target vb.mi.rngs_tilde vb.mi.clds_tilde vb.mi.plts_tilde vb.mi.mrbls_tilde`.
5. Crea il package `Documenti/Max 9/Packages/vb.mi/` sul **disco locale**. Copia:
   - i quattro `.mxe64` da `externals/` di vb.mi-dev in `vb.mi/externals/`;
   - i `.maxhelp` da `help/` in `vb.mi/help/`;
   - `package-info.json` e `License.md` nella cartella `vb.mi/`.
6. Verifica: apri `patchers/ag_mitest.maxpat`. Se nessuna box è tratteggiata, gli external si caricano.

> **Non tenere gli external su un disco di rete.** Con gli external dentro al progetto, su un'unità di rete (qui X:, `\\CexStation`), Max si caricava ma si chiudeva di colpo all'accensione dell'audio. Windows non riusciva a leggere dalla rete il codice degli external (errori 0xC0000006 e 0xC00000C4). Dal package locale funzionano.

Provato con vb.mi-dev al commit cd3a5c9: compilano senza errori (solo avvisi).

## Avvio rapido

1. Apri `Cex_AutoGen_001.maxproj` in Max 9. La patch principale si apre in presentation mode.
2. Accendi l'audio (altoparlante in alto) e premi **Play**.
3. Ogni 8 battiti arriva un accordo nuovo; ogni 16 battiti cambia l'insieme di note.
4. Con **Rack / Orbit** in alto a destra cambi layout.
5. Clicca un nome di voce (Pad … Plaits) per vedere e regolare le sue 8 manopole.

## Interfaccia

I due layout usano **gli stessi controlli**: lo switch cambia solo posizione e visibilità, quindi valori e mapping dei controller restano identici.

### Intestazione (uguale nei due layout)

Play, BPM, posizione (battuta e battito), insieme di note attivo con le quattro note dell'accordo, **Rec**, audio on/off, switch **Rack / Orbit**.

### Layout A: Rack

![Layout Rack](media/ui_rack.jpg)

- **In alto**:
  - la tastiera dei due insiemi di note (clic su una nota = accesa/spenta);
  - **Step**: ogni quanti battiti avanzano i sequencer;
  - **Chord**: ogni quanti battiti si cambia insieme;
  - **Swap set**: cambia insieme subito;
  - le manopole **Walk Rate** e **Walk Depth** (random walk sulla wavetable) e **Range** (escursione dei sequencer in ottave).
- **Tab Pad … Delay**: scelgono la voce mostrata nel pannello in basso e sul banco Voice del Roto-Control.
- **Strisce**: una per canale, con Send A (al Verb), Send B (al Delay), volume, Mute e Solo. A destra il Master con la manopola **Comp**.
- **Pannello in basso**: le 8 manopole della voce selezionata.

### Layout B: Orbit

![Layout Orbit](media/ui_orbit.jpg)

- **A sinistra**: i quattro sequencer come anelli concentrici (2, 7, 5 e 4 passi), con il passo corrente evidenziato. Al centro l'accordo e l'insieme attivo.
- **A destra**:
  - la selezione della voce e le sue 8 manopole;
  - la tastiera delle note con Step, Chord, Swap, le manopole del random walk e **Comp**;
  - sotto, un mixer compatto con volume, Mute e Solo.

Le mandate si regolano dal layout Rack o dal Roto-Control.

## Le voci

### Pad

Dalla patch VCV: 4 AddrSeq, poi i quantizzatori, poi VCO2 con la wavetable "Basic", poi VCA con le rampe di Rampage, poi VCF.

Quattro oscillatori a wavetable, uno per nota dell'accordo, ognuno con un inviluppo lento riavviato a ogni accordo. La wavetable è quella originale: 4 forme da 1024 campioni, in `data/wavetable_basic.wav`. Poi un passa-basso a 2 poli con LFO sul taglio, e il pan. Un random walk sposta la posizione nella wavetable. Il Pad è anche la sorgente audio di Rings e Clouds.

| Manopola | Cosa fa |
|---|---|
| Cutoff, Reso | passa-basso |
| LFO Depth, LFO Rate | LFO sul taglio (ottave, Hz) |
| Wave | posizione di base nella wavetable |
| Attack, Release | inviluppo delle 4 voci |
| Pan | panorama |

### Drone

Dalla patch VCV: Muxlicer, poi 2 EvenVCO con SlewLimiter, poi Pulsars, poi Feline.

Due oscillatori gravi (note di base C1 e C2) seguono una sequenza di 8 valori presa dalla patch VCV, letta dalle due voci a 4 passi di distanza e quantizzata sull'insieme attivo. Il primo ha una forma "even" (fondamentale più ottava). Il secondo passa a ciclo per even, triangolo, dente di sega e quadra, guidato da un LFO lento. Poi glide, panorama stereo e un passa-basso per canale con il taglio mosso da un random walk.

| Manopola | Cosa fa |
|---|---|
| Transpose | trasposizione in semitoni |
| Glide | tempo di scivolamento tra le note |
| Detune | scordatura del secondo oscillatore (cent) |
| Morph | velocità del ciclo di forme d'onda |
| Cutoff, Reso | passa-basso |
| Mix | primo ↔ secondo oscillatore |
| Spread | larghezza stereo |

### Noise

Dalla patch VCV: Noise Plethora, poi 3 LVCF, poi HexmixVCA, con gli inviluppi di Rampage battuti dai Mex.

Tre rumori (bianco, rosa, viola), ognuno in un passa-banda a 4 poli con la frequenza mossa da un random walk. Due inviluppi percussivi li aprono a ottavi, seguendo i due pattern di 8 passi della patch VCV, con accenti: l'inviluppo A apre il primo strato, il B il secondo, il più alto dei due il terzo.

| Manopola | Cosa fa |
|---|---|
| Density | probabilità che un colpo suoni |
| Decay | durata dei colpi |
| Band 1, Band 2, Band 3 | frequenze dei tre passa-banda |
| Q | strettezza dei passa-banda |
| Walk | escursione dei random walk |
| Width | larghezza stereo |

### Rings

Dalla patch VCV: il Pad passa per Shelves ed entra in Rings; Marbles fa lo strum, Stages muove i parametri, Veils fa il tremolo.

`vb.mi.rngs~` con eccitatore esterno: risuona sul suono del Pad, a 2 voci. Lo strum arriva da Marbles. Quattro inviluppi in loop, lenti come gli Stages della patch, muovono structure, brightness, damping e position attorno ai valori delle manopole. Un LFO lento fa il tremolo.

| Manopola | Cosa fa |
|---|---|
| Note | nota del risonatore |
| Model | Modal, Sympathetic, String, FM Voice, Symp Quant, String Verb |
| Structure, Brightness, Damping, Position | valori di base del risonatore |
| Motion | quanto si muovono i quattro parametri |
| Tremolo | profondità del tremolo |

### Clouds

Dalla patch VCV: il Pad passa per Shelves ed entra in Clouds; un random walk muove la position; in uscita c'è Feline.

`vb.mi.clds~` granula il Pad in stereo, solo segnale elaborato. Un random walk sposta la position.

| Manopola | Cosa fa |
|---|---|
| Position | posizione di base nel buffer |
| Size | grandezza dei grani |
| Pitch | trasposizione dei grani (semitoni) |
| Density, Texture | densità e forma dei grani |
| Feedback, Reverb | feedback e riverbero interni |
| Walk | escursione del random walk sulla position |

### Plaits

Dalla patch VCV: l'accordo va a Plaits; Marbles dà il trigger e il valore Y sul morph; poi PolyLPG, VCA e Delay.

Quattro `vb.mi.plts~`, uno per nota dell'accordo, con il filtro LPG interno. A ogni ottavo Marbles tira una moneta: o suona Plaits, con un nuovo valore casuale sul morph, o Rings fa lo strum.

| Manopola | Cosa fa |
|---|---|
| Model | uno dei 24 motori di Plaits (VA, Waveshape, FM, Formant, …, Chiptune) |
| Harmonics, Timbre, Morph | timbro del motore |
| Decay, Colour | LPG interno: durata e colore |
| Octave | ottava rispetto all'accordo |
| Bias | probabilità che a ogni ottavo suoni Plaits invece di Rings |

## Effetti

Si scelgono con i tab **Verb** e **Delay**, come le voci: le loro 8 manopole compaiono nel pannello in basso e nel banco Voice del Roto-Control.

### Verb

Plate di Jon Dattorro ("Effect Design, Part 1", 1997) scritto in gen~ (`code/ag_verb.genexpr`), al posto dei due Plateau della patch VCV. Riceve la mandata A. L'ingresso stereo è sommato in mono, poi passa per predelay, un filtro di banda e quattro allpass di diffusione. Il "tank" ha due rami incrociati, con un allpass modulato, damping e decay in ognuno; le uscite stereo sono le prese originali di Dattorro.

| Manopola | Cosa fa |
|---|---|
| Size | grandezza della stanza (scala le lunghezze dei ritardi da 0.4x a 1.6x) |
| Decay | tempo di decadimento |
| Predelay | ritardo prima del riverbero (ms) |
| Damping | passa-basso nel tank: più basso = coda più scura |
| Tone | passa-basso in ingresso |
| Diffusion | diffusione dell'ingresso: bassa = attacchi più distinti |
| Mod | modulazione degli allpass del tank: toglie la metallicità |
| Width | larghezza stereo |

### Delay

Delay stereo a tempo in gen~ (`code/ag_delay.genexpr`), al posto del Delay dedicato a Plaits della patch VCV. Riceve la mandata B; il tempo segue il BPM.

| Manopola | Cosa fa |
|---|---|
| Time | 1/16, 1/8, 1/8 puntato, 1/4, 1/4 puntato, 1/2, 1 battuta |
| Feedback | quante ripetizioni |
| Tone, Low Cut | passa-basso e passa-alto nel feedback |
| Ping-Pong | quanto le ripetizioni passano da un canale all'altro |
| Offset | ritardo in più sul canale destro |
| Wow | modulazione lenta del tempo, stile nastro |
| Drive | saturazione morbida nel feedback |

### Compressore e registrazione

- **Comp** (sul master, banco Engine del Roto-Control, manopola 7): una sola manopola. A 0 è spento; salendo scendono la soglia (fino a −30 dB) e sale il rapporto (fino a 6:1), con compensazione del guadagno. Attacco 10 ms, rilascio 150 ms. In fondo un limitatore morbido tiene il segnale sotto −1 dBFS.
- **Rec**: registra il master (dopo il volume) in `recordings/AutoGen_<data>_<ora>.wav`, WAV stereo a 24 bit. Un clic avvia, un altro ferma. I file registrati sono esclusi da git.

## Mixer

Otto canali stereo: Pad, Drone, Noise, Rings, Clouds, Plaits, Verb, Delay. Ogni canale ha volume, Mute e Solo; le sei voci hanno anche Send A (al Verb) e Send B (al Delay). Le voci partono a −6 dB per lasciare spazio sul master.

Le mandate partono già aperte dove la patch VCV aveva effetti dedicati: Rings e Clouds 0.35 al Verb (il Plateau), Plaits 0.4 al Delay; poi Pad 0.2 e Plaits 0.2 al Verb, Noise 0.15 al Delay.

Il Solo vale anche per i ritorni: con una voce in solo, Verb e Delay tacciono, a meno di metterli in solo anch'essi.

## Controller

### Roto-Control

1. Importa `data/roto_setup.json` in ROTO-SETUP (File > Import) e mandalo al Roto-Control.
2. Metti il Roto-Control in modalità MIDI e collegalo alla porta "Roto-Control".

Ci sono quattro banchi (frecce < >). I nomi fissi sul display sono sempre veri, tranne nel banco Voice:

| Banco | Manopole 1-8 |
|---|---|
| Mixer | volume di Pad, Drone, Noise, Rings, Clouds, Plaits, Verb, Delay |
| Voice | le 8 manopole della voce selezionata (i nomi veri sono nella riga Roto-Control della patch) |
| Sends | Send A delle 6 voci, Verb Size, Verb Decay |
| Engine | BPM, Step Div, Chord Div, Walk Rate, Walk Depth, Range, Comp, Master |

- In tutti i banchi i pulsanti 1-8 selezionano Pad, Drone, Noise, Rings, Clouds, Plaits, Verb, Delay; il LED acceso segna la selezione.
- Le manopole sono motorizzate: seguono anche i cambi fatti con il mouse o con il Launchpad.
- Canali MIDI: banco 1 = 16, banco 2 = 15, banco 3 = 14, banco 4 = 13. Manopole CC 70-77, pulsanti CC 80-87.

### Launchpad Mini MK3

Usa la porta MIDIIN2/MIDIOUT2 in modalità Programmer. La patch attiva questa modalità all'apertura (premi **init** se ricolleghi il Launchpad) e alla chiusura riporta il Launchpad alla configurazione di fabbrica.

| Riga | Funzione |
|---|---|
| 1 | seleziona Pad … Plaits (viola), Verb, Delay (verde); bianco = selezionato |
| 2-3 | insieme di note A: riga 2 tasti neri, riga 3 tasti bianchi (C D E F G A B) |
| 4-5 | insieme di note B, come sopra |
| 6 | mute degli 8 canali (rosso) |
| 7 | solo degli 8 canali (ambra) |
| 8 | avanzamento del passo dei sequencer (un pad per battito) |

Riga in alto: Play, Swap, BPM −, BPM +, Rack, Orbit.

## Struttura del repository

| Percorso | Contenuto |
|---|---|
| `Cex_AutoGen_001.maxproj` | progetto Max |
| `patchers/Cex_AutoGen_001.maxpat` | patch principale (generata) |
| `patchers/ag_pad.gendsp`, `ag_drone.gendsp`, `ag_noise.gendsp` | voci in gen~ (generate da `code/ag_*.genexpr`) |
| `patchers/ag_verb.gendsp`, `ag_delay.gendsp`, `ag_comp.gendsp` | effetti e compressore in gen~ |
| `patchers/ag_mitest.maxpat` | prova di caricamento degli external vb.mi |
| `code/ag_engine.js` | motore: clock, sequencer, insiemi di note, Marbles, Stages, random walk |
| `code/ag_*.genexpr` | codice GenExpr di voci, effetti e compressore |
| `code/ag_rec.js` | registrazione del master |
| `code/ag_layout.js` | switch dei layout e manopole della voce selezionata |
| `code/ag_mix.js` | logica di mute e solo |
| `code/ag_orbit.js`, `code/ag_keys.js` | viste v8ui: anelli dei sequencer, tastiera delle note |
| `code/ag_roto.js`, `code/ag_launchpad.js` | controller |
| `other/genera_patch.js` | genera patch, gen~ e tabella dei layout |
| `other/genera_roto_setup.js` | genera `data/roto_setup.json` |
| `data/wavetable_basic.wav` | wavetable estratta dalla patch VCV |
| `media/` | screenshot dell'interfaccia |
| `recordings/` | registrazioni del master (escluse da git) |
| `Cex_AutoGen_001_PROGETTO.md` | decisioni, corrispondenze VCV → Max, diario |

### Rigenerare le patch

Le patch sono **generate**. Per modificarle:

1. Cambia `other/genera_patch.js`, oppure il codice delle voci in `code/ag_*.genexpr`.
2. Lancia `node other/genera_patch.js`.

Le modifiche fatte a mano in Max si perdono alla rigenerazione.

## Limiti noti

- Shelves (l'equalizzatore prima di Rings e Clouds) non è ricostruito. I due Plateau e il Delay dedicato a Plaits della patch VCV sono sostituiti da Verb e Delay generali, con le mandate già aperte.
- Rings segue una nota fissa (manopola Note), come nella patch VCV, dove l'ingresso V/OCT di Rings non è collegato.

## Licenza

GPL-3.0 (vedi `LICENSE`). Gli external vb.mi sono MIT (Volker Böhm, Emilie Gillet) e non sono inclusi.
