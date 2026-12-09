# Cex_AutoGen_001

Patch generativa in **Max 9** (Cycling '74), ricostruita a partire da una patch di VCV Rack 2 (`regenera_patch.vcv`, 83 moduli). Suona da sola: un clock a 114 BPM fa avanzare quattro sequencer, gli accordi passano tra due insiemi di note, e diverse voci (wavetable, drone, rumore, Rings, Clouds, Plaits) finiscono in un mixer con riverbero e delay.

Le voci di Mutable Instruments usano i port per Max di **Volker Böhm** ([vb.mi-dev](https://github.com/v7b1/vb.mi-dev)), compilati per Windows (vedi [Installare gli external](#installare-gli-external-vbmi)).

L'interfaccia è pensata per due controller: **Novation Launchpad Mini MK3** e **Melbourne Instruments Roto-Control**.

## Stato

Il progetto si costruisce in fasi:

| Fase | Contenuto | Stato |
|---|---|---|
| 1 | Clock, 4 sequencer, insiemi di note A/B, voce **Pad** a wavetable, mixer, layout Rack/Orbit, controller | fatto |
| 2 | Voce **Drone** (2 oscillatori + slew) e voce **Noise** (rumore filtrato aperto da gate) | fatto |
| 3 | Voci **Rings**, **Clouds**, **Plaits** (vb.mi), note e inviluppi stile Marbles/Stages | da fare |
| 4 | **Verb** (plate di Dattorro in gen~), **Delay**, compressore sul master, registrazione | da fare |

Le strisce del mixer delle voci non ancora costruite ci sono già, ma sono mute. Le voci partono a −6 dB per lasciare spazio sul master.

## Requisiti

- Max 9.x (oggetti `[v8]` e `[v8ui]`). Provato con Max 9.2.2 su Windows 11.
- Per le voci Rings, Clouds e Plaits (dalla fase 3): gli external `vb.mi.rngs~`, `vb.mi.clds~`, `vb.mi.plts~`, `vb.mi.mrbls~` nella cartella `externals/` (non sono nel repository).
- Opzionale: Launchpad Mini MK3 e Roto-Control.
- Opzionale: Node.js, solo per rigenerare le patch con `other/genera_patch.js`.

### Installare gli external vb.mi

I port di Volker Böhm escono già compilati solo per macOS. Su Windows vanno compilati (licenza MIT, codice di Mutable Instruments di Emilie Gillet, MIT):

1. Servono Visual Studio 2022 (anche solo Build Tools, con C++) e CMake (quello incluso in Visual Studio va bene).
2. Clona il repository con i sottomoduli: `git clone --recursive https://github.com/v7b1/vb.mi-dev`.
3. Compila libsamplerate: in `source/libs/libsamplerate` crea `build`, poi `cmake -DLIBSAMPLERATE_EXAMPLES=OFF -DBUILD_TESTING=OFF ..` e `cmake --build . --config Release`.
4. Nella radice crea `build`, poi `cmake -G "Visual Studio 17 2022" -A x64 ..` e compila solo i quattro che servono:
   `cmake --build . --config Release --target vb.mi.rngs_tilde vb.mi.clds_tilde vb.mi.plts_tilde vb.mi.mrbls_tilde`.
5. Copia i quattro `.mxe64` da `externals/` di vb.mi-dev nella cartella `externals/` di questo progetto, e se vuoi i `.maxhelp` da `help/` nella cartella `help/`.
6. Verifica: apri `patchers/ag_mitest.maxpat`; se nessuna box è tratteggiata, gli external si caricano.

Provato con vb.mi-dev al commit cd3a5c9: compilano senza errori (solo avvisi) e si caricano in Max 9.2.2.

## Avvio rapido

1. Apri `Cex_AutoGen_001.maxproj` in Max 9. La patch principale si apre in presentation mode.
2. Accendi l'audio (altoparlante in alto) e premi **Play**.
3. Ogni 8 battiti arriva un accordo nuovo; ogni 16 battiti si passa dall'insieme di note A (D E G A) al B (C F G A).
4. Con **Rack / Orbit** in alto a destra cambi layout: i controlli sono gli stessi, cambia solo la disposizione.

## Interfaccia

### Intestazione (uguale nei due layout)

Play, BPM, posizione (battuta e battito), insieme di note attivo con le quattro note dell'accordo, audio on/off, switch **Rack / Orbit**.

### Layout A: Rack

- In alto la tastiera dei due insiemi di note (clic su una nota = accesa/spenta), **Step** (ogni quanti battiti avanzano i sequencer), **Chord** (ogni quanti battiti si cambia insieme), **Swap set** (cambia subito), e le manopole **Walk Rate**, **Walk Depth**, **Range**.
- La fila di tab Pad … Delay seleziona la voce (o l'effetto) mostrata nel pannello in basso e sul banco Voice del Roto-Control.
- Una striscia per canale: Send A (al Verb), Send B (al Delay), volume, Mute, Solo. A destra il Master.
- In basso le 8 manopole della voce selezionata.

### Layout B: Orbit

- A sinistra i quattro sequencer come anelli concentrici (2, 7, 5 e 4 passi) con il passo corrente, e al centro l'accordo.
- A destra: selezione voce e le sue 8 manopole, la tastiera delle note con Step, Chord, Swap e le manopole del random walk, sotto un mixer compatto (volume, Mute, Solo). Le mandate si regolano dal layout Rack o dal Roto-Control.

### Voce Pad (fase 1)

Quattro oscillatori a wavetable (la wavetable "Basic" della patch VCV, 4 forme da 1024 campioni, in `data/wavetable_basic.wav`), uno per nota dell'accordo, ognuno con un inviluppo lento riavviato a ogni accordo. Poi un passa-basso a 2 poli con LFO sul taglio, e il pan. Un random walk sposta la posizione nella wavetable.

Manopole: Cutoff, Reso, LFO Depth, LFO Rate, Wave (posizione di base nella wavetable), Attack, Release, Pan.

### Voce Drone (fase 2)

Due oscillatori molto gravi (note di base C1 e C2) che seguono una sequenza di 8 valori presa dalla patch VCV, letta dalle due voci a 4 passi di distanza. Avanza ogni 2 × Step battiti, ed è quantizzata con lo stesso insieme di note degli accordi. Il primo oscillatore ha una forma "even" (fondamentale più ottava); il secondo passa a ciclo per even, triangolo, dente di sega e quadra, guidato da un LFO lento. Poi glide sulle note, panorama stereo e un passa-basso per canale con il taglio mosso da un random walk.

Manopole: Transpose (semitoni), Glide, Detune (cent del secondo oscillatore), Morph (velocità del ciclo di forme), Cutoff, Reso, Mix (primo ↔ secondo oscillatore), Spread (larghezza stereo).

### Voce Noise (fase 2)

Tre rumori (bianco, rosa, viola), ognuno in un passa-banda a 4 poli con la frequenza mossa da un random walk. Due inviluppi percussivi li aprono a ottavi, seguendo i due pattern di 8 passi della patch VCV (con accenti): l'inviluppo A apre il primo strato, il B il secondo, il più alto dei due il terzo.

Manopole: Density (probabilità che un colpo suoni), Decay, Band 1, Band 2, Band 3 (frequenze dei passa-banda), Q, Walk (escursione dei random walk), Width (larghezza stereo).

## Controller

### Roto-Control

Importa `data/roto_setup.json` in ROTO-SETUP (File > Import) e mandalo al Roto-Control. Il Roto-Control deve essere in modalità MIDI e collegato alla porta "Roto-Control".

Quattro banchi (frecce < >), con nomi fissi sul display che sono sempre veri, tranne il banco Voice:

| Banco | Manopole 1-8 |
|---|---|
| Mixer | volume di Pad, Drone, Noise, Rings, Clouds, Plaits, Verb, Delay |
| Voice | le 8 manopole della voce selezionata (i nomi veri sono nella riga Roto-Control della patch) |
| Sends | Send A delle 6 voci, Verb Size, Verb Decay (questi due dalla fase 4) |
| Engine | BPM, Step Div, Chord Div, Walk Rate, Walk Depth, Range, Comp (fase 4), Master |

In tutti i banchi i pulsanti 1-8 selezionano Pad, Drone, Noise, Rings, Clouds, Plaits, Verb, Delay; il LED acceso segna la selezione. Le manopole sono motorizzate: seguono anche i cambi fatti con il mouse o con il Launchpad. Canali MIDI: banco 1 = 16, banco 2 = 15, banco 3 = 14, banco 4 = 13; manopole CC 70-77, pulsanti CC 80-87.

### Launchpad Mini MK3

Porta MIDIIN2/MIDIOUT2, modalità Programmer (la attiva la patch; premi **init** se ricolleghi il Launchpad). Alla chiusura della patch torna alla configurazione di fabbrica.

| Riga | Funzione |
|---|---|
| 1 | seleziona Pad … Plaits (viola), Verb, Delay (verde); bianco = selezionato |
| 2-3 | insieme di note A: riga 2 tasti neri, riga 3 tasti bianchi (C D E F G A B) |
| 4-5 | insieme di note B, come sopra |
| 6 | mute degli 8 canali |
| 7 | solo degli 8 canali |
| 8 | avanzamento del passo dei sequencer (un pad per battito) |

Riga in alto: Play, Swap, BPM −, BPM +, Rack, Orbit.

## Struttura

| Percorso | Contenuto |
|---|---|
| `patchers/Cex_AutoGen_001.maxpat` | patch principale (generata) |
| `patchers/ag_pad.gendsp`, `ag_drone.gendsp`, `ag_noise.gendsp` | voci in gen~ (generate da `code/ag_*.genexpr`) |
| `patchers/ag_mitest.maxpat` | prova di caricamento degli external vb.mi |
| `code/ag_engine.js` | motore: clock, 4 sequencer, insiemi di note, random walk, note del Drone, colpi del Noise |
| `code/ag_layout.js` | switch dei layout Rack/Orbit e manopole della voce selezionata |
| `code/ag_mix.js` | logica di mute e solo |
| `code/ag_orbit.js`, `code/ag_keys.js` | viste v8ui: anelli dei sequencer, tastiera delle note |
| `code/ag_roto.js`, `code/ag_launchpad.js` | controller |
| `other/genera_patch.js` | genera patch, gen~ e tabella dei layout |
| `other/genera_roto_setup.js` | genera `data/roto_setup.json` |
| `data/wavetable_basic.wav` | wavetable estratta dalla patch VCV |
| `externals/` | external vb.mi compilati (esclusi da git) |

Le patch sono **generate**: per modificarle cambia `other/genera_patch.js` e rilancia `node other/genera_patch.js`. Modifiche fatte a mano in Max vanno perse alla rigenerazione.

## Licenza

GPL-3.0 (vedi `LICENSE`). Gli external vb.mi sono MIT (Volker Böhm, Emilie Gillet) e non sono inclusi.
