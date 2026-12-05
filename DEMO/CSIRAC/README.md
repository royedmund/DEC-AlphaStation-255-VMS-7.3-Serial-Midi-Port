# Boot Sequence: A Digital Odyssey — CSIRAC Heritage Edition

**Primary ACMS demonstration:** [ACMSDEMO.MID](ACMSDEMO.MID). An independent musical tribute to the [Australian Computer Museum Society](https://acms.org.au/), Australian computer-music heritage and DEC computing history.

## Inspiration: CSIRAC (1950–1951)

Australia's CSIR Mk 1, later renamed CSIRAC, pioneered real-time music on a digital computer. Programmer Geoff Hill used timed electrical pulses sent to a loudspeaker rather than a modern synthesiser. The machine performed Kenneth J. Alford's 1914 *Colonel Bogey March* at the Sydney Conference of Automatic Computing Machines in 1951 (the Victorian Heritage Register dates the conference to 7–9 August). No known contemporary recording of that performance survives. Paul Doornbusch and collaborators reconstructed its sound through surviving paper tapes, technical documentation and engineers' knowledge.

The first ten seconds retain the previous deliberately austere, monophonic GM square-wave interpretation of the familiar march. It is not a transcription of the ABC audio or Doornbusch's reconstruction, nor a cycle-accurate model of CSIRAC. The **Electronic Warp** revision now uses the opening Colonel Bogey contour throughout: each electronic section restates it and follows with a newly composed answer derived from the motif. The tempo changes, octave echoes, chopped notes, pitch bends, key shift, tape motor sweeps, synth bass, digital chirps and drum-machine grooves transform the same musical material into electronic pop. The finale returns to the dry square wave. No original recordings or samples are embedded; the separate Machine Room and original demo editions remain unchanged.

| Approx. start | Section | Tempo |
|---|---|---|
| 0:00 | CSIRAC — dry monophonic Colonel Bogey motif | 120 BPM |
| 0:10 | Valve to transistor | 120 BPM |
| 0:26 | Electro march | 128 BPM |
| 0:41 | Tape speed wobble | 136 BPM |
| 0:55 | Digital pop chorus | 144 BPM |
| 1:08 | Clock fault / half-time illusion | 112 BPM |
| 1:26 | Overclocked stutter | 156 BPM |
| 1:38 | Warp drive | 164 BPM |
| 1:50 | Neon reprise | 144 BPM |
| 2:03 | Final transmission | 132 BPM |
| 2:17 | Final dry square-wave reprise | 120 BPM |

GM1, SMF format 1, 10 tracks, 96 PPQN, 31,486 bytes, 146.988 seconds, 3,117 note-ons; peak 9 simultaneous MIDI notes (not a hardware partial count). Target Roland SC-55 and dedicated AlphaStation Pico 2; below 256 KiB upload limit. No GS-specific sounds or SysEx. Byte-level validation checked chunk boundaries, VLQs, matched note events, all ten end-of-track events, tempo changes and the monophonic opening. Physical playback and audible quality remain to be tested.

Rebuild from this directory: `node CSIRAC.js ACMSDEMO.MID`. The former two-argument invocation is accepted for convenience, but the Machine Room input is no longer used. Transfer in binary mode and use MIDIPLAY or MIDIVIS as described in the project README.

## Historical references

- [University of Melbourne — The music of CSIRAC](https://cis.unimelb.edu.au/about/history/csirac/music)
- [Paul Doornbusch — CSIRAC: The First Computer to Play Music](https://www.doornbusch.net/csirac.html)
- [ABC Science Show — Recreating the first digital computer music](https://www.abc.net.au/listen/programs/scienceshow/recreating-the-first-digital-computer-music/11227382)
- [Victorian Heritage Register — CSIRAC](https://vhd.heritagecouncil.vic.gov.au/places/114928)
- [Kenneth J. Alford — Colonel Bogey March, public-domain score](https://imslp.org/wiki/Colonel_Bogey_March_(Alford%2C_Kenneth_J.))
- [The sounds of DEC mini-computers](https://www.youtube.com/watch?v=aGOM7SozBJk)
