# Boot Sequence: A Digital Odyssey — CSIRAC Heritage Edition

**Primary ACMS demonstration:** [ACMSDEMO.MID](ACMSDEMO.MID). An independent musical tribute to the [Australian Computer Museum Society](https://acms.org.au/), Australian computer-music heritage and DEC computing history.

## Inspiration: CSIRAC (1950–1951)

Australia's CSIR Mk 1, later renamed CSIRAC, was developed at the Sydney Radiophysics Laboratory of CSIR (later CSIRO), ran its first test program on 14 November 1949, and pioneered real-time computer music. Programmer Geoff Hill used timed electrical pulses sent to a loudspeaker rather than a modern synthesiser. The machine performed Kenneth J. Alford's 1914 *Colonel Bogey March* at the Sydney Conference of Automatic Computing Machines in 1951. No known contemporary recording of that performance survives. Paul Doornbusch and collaborators reconstructed its sound through surviving paper tapes, technical documentation and engineers' knowledge.

The first ten seconds retain the existing monophonic GM square-wave interpretation of the familiar march. It is not a transcription of the ABC audio or Doornbusch's reconstruction, nor a cycle-accurate model of CSIRAC. The **Electronic Warp — Celebration** revision develops the Colonel Bogey contour throughout: bright saw-wave stabs, bouncing octave synth bass, crystal plucks, rapidly interlocking arpeggios and increasingly energetic percussion expand the electronic sound. Later sections shift towards relative-major harmony and a rising, newly composed answer to the original motif. Strings, brass, timpani and flute contribute to a joyful 192 BPM electronic/orchestral jubilee. A four-bar decelerating coda progressively removes instruments, then all channels are silenced and the exact original ten-second square-wave sequence returns alone. Five two-channel dial-up modem homages occur 26 seconds apart, beginning at 0:26, 0:52, 1:18, 1:44 and 2:10. The fifth connection finishes before the decelerating coda, leaving the entire return to the classic CSIRAC motif free of modem effects. Each includes dial tone, dual-tone digits, ringback, an answer carrier, rapid alternating training tones, pitch-swept squeals and connection chatter, resolving into Colonel Bogey. Each successive connection is faster in real time and increasingly warped through pitch drift, wider bends, modulation and a gradual change from square waves to saw waves. The underlying arrangement continues with briefly reduced accompaniment expression. The effects are GM1 synthesis, not sampled audio or an actual communications signal. No original recordings or samples are embedded; retired demos remain in Git history.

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
| 1:55 | Final transmission / orchestral lift | 188 BPM |
| 2:05 | Celebration / digital jubilee | 192 BPM |
| 2:15 | Celebration echoes / gradual power down | 168 → 120 BPM |
| 2:22 | All sounds off / half-second pause | 120 BPM |
| 2:22 | Exact opening motif reprise, square wave alone | 120 BPM |

### Dial-up connection progression

| Connection | Approx. start | Audible note span | Character |
|---|---|---:|---|
| 1 | 0:26 | 6.64 s | Classic square-wave |
| 2 | 0:52 | 5.67 s | Faster, slight pitch drift |
| 3 | 1:18 | 4.83 s | Brighter saw-wave response |
| 4 | 1:44 | 3.99 s | Stronger modulation and sweeps |
| 5 | 2:10 | 3.14 s | Fastest, both saw-wave channels |

GM1, SMF format 1, 17 tracks, 96 PPQN, 55,207 bytes, 152.493 seconds, 5,481 note-ons; peak 15 simultaneous MIDI notes (not a hardware partial count). Target Roland SC-55 and dedicated AlphaStation Pico 2; below 256 KiB upload limit. No GS-specific sounds or SysEx. Structural validation checked chunk boundaries, VLQs, matched note events, all 17 end-of-track events, tempo changes, identical opening and closing note sequences and preservation of all underlying musical note events and tempos, and five 88-note modem sequences with decreasing duration. Physical playback, partial usage and audible quality remain to be tested.

Rebuild from this directory: `node CSIRAC.js ACMSDEMO.MID`. Transfer in binary mode and use MIDIPLAY or MIDIVIS as described in the [project README](../../README.md).

## Historical references

- [CSIRO — Our first computer turns 75 today!](https://www.csiro.au/news/All/Articles/2024/November/Our-first-computer-turns-75-today)

- [University of Melbourne — The music of CSIRAC](https://cis.unimelb.edu.au/about/history/csirac/music)
- [Paul Doornbusch — CSIRAC: The First Computer to Play Music](https://www.doornbusch.net/csirac.html)
- [ABC Science Show — Recreating the first digital computer music](https://www.abc.net.au/listen/programs/scienceshow/recreating-the-first-digital-computer-music/11227382)
- [Museums Victoria — CSIRAC and the Radiophysics Laboratory](https://collections.museumsvictoria.com.au/articles/1489)
- [Kenneth J. Alford — Colonel Bogey March, public-domain score](https://imslp.org/wiki/Colonel_Bogey_March_%28Alford%2C_Kenneth_J.%29)
