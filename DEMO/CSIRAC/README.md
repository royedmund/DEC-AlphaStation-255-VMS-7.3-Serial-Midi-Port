# Boot Sequence: A Digital Odyssey — CSIRAC Heritage Edition

**Primary ACMS demonstration:** [ACMSDEMO.MID](ACMSDEMO.MID). An independent musical tribute to the [Australian Computer Museum Society](https://acms.org.au/), Australian computer-music heritage and DEC computing history.

## Inspiration: CSIRAC (1950–1951)

Australia's CSIR Mk 1, later renamed CSIRAC, was developed at the Sydney Radiophysics Laboratory of CSIR (later CSIRO), ran its first test program on 14 November 1949, and pioneered real-time computer music. Programmer Geoff Hill used timed electrical pulses sent to a loudspeaker rather than a modern synthesiser. The machine performed Kenneth J. Alford's 1914 *Colonel Bogey March* at the Sydney Conference of Automatic Computing Machines in 1951. No known contemporary recording of that performance survives. Paul Doornbusch and collaborators reconstructed its sound through surviving paper tapes, technical documentation and engineers' knowledge.

The first ten seconds retain the previous deliberately austere, monophonic GM square-wave interpretation of the familiar march. It is not a transcription of the ABC audio or Doornbusch's reconstruction, nor a cycle-accurate model of CSIRAC. The **Electronic Warp — Orchestral Crescendo** revision develops the Colonel Bogey contour throughout, with a newly composed answer derived from the motif. Octave echoes, chopped notes, pitch bends, key shifts, tape motor sweeps and drum-machine grooves grow steadily faster. Orchestral strings, French horns, brass, timpani and flute join in stages, culminating in a frantic 188 BPM electronic/orchestral finale. At the climax all channels are silenced (including release tails), a half-second pause follows, and the exact original ten-second square-wave note sequence returns completely alone. No original recordings or samples are embedded; the earlier Machine Room and original demo editions have been retired from the current tree and remain in Git history.

| Approx. start | Section | Tempo |
|---|---|---|
| 0:00 | CSIRAC — dry monophonic Colonel Bogey motif | 120 BPM |
| 0:10 | Valve to transistor | 120 BPM |
| 0:26 | Electro march | 128 BPM |
| 0:41 | Tape speed wobble | 136 BPM |
| 0:55 | Digital pop chorus | 144 BPM |
| 1:08 | Clock fault / orchestral pulse | 152 BPM |
| 1:21 | Overclocked stutter | 160 BPM |
| 1:33 | Warp drive | 172 BPM |
| 1:44 | Neon symphony | 180 BPM |
| 1:55 | Final transmission / orchestral climax | 188 BPM |
| 2:05 | Hard stop / half-second silence | 120 BPM |
| 2:06 | Exact opening motif reprise, square wave alone | 120 BPM |

GM1, SMF format 1, 14 tracks, 96 PPQN, 37,383 bytes, 135.625 seconds, 3,736 note-ons; peak 12 simultaneous MIDI notes (not a hardware partial count). Target Roland SC-55 and dedicated AlphaStation Pico 2; below 256 KiB upload limit. No GS-specific sounds or SysEx. Byte-level validation checked chunk boundaries, VLQs, matched note events, all 14 end-of-track events, tempo changes, identical monophonic opening and closing note sequences, and no active notes during the intervening shutdown. Physical playback, partial usage and audible quality remain to be tested.

Rebuild from this directory: `node CSIRAC.js ACMSDEMO.MID`. The former two-argument invocation is accepted for convenience, but the Machine Room input is no longer used. Transfer in binary mode and use MIDIPLAY or MIDIVIS as described in the [project README](../../README.md).

## Historical references

- [CSIRO — Our first computer turns 75 today!](https://www.csiro.au/news/All/Articles/2024/November/Our-first-computer-turns-75-today)

- [University of Melbourne — The music of CSIRAC](https://cis.unimelb.edu.au/about/history/csirac/music)
- [Paul Doornbusch — CSIRAC: The First Computer to Play Music](https://www.doornbusch.net/csirac.html)
- [ABC Science Show — Recreating the first digital computer music](https://www.abc.net.au/listen/programs/scienceshow/recreating-the-first-digital-computer-music/11227382)
- [Museums Victoria — CSIRAC and the Radiophysics Laboratory](https://collections.museumsvictoria.com.au/articles/1489)
- [Kenneth J. Alford — Colonel Bogey March, public-domain score](https://imslp.org/wiki/Colonel_Bogey_March_%28Alford%2C_Kenneth_J.%29)
