# Boot Sequence: A Digital Odyssey — CSIRAC Heritage Edition

**Primary ACMS demonstration:** [ACMSDEMO.MID](ACMSDEMO.MID). An independent musical tribute to the [Australian Computer Museum Society](https://acms.org.au/), Australian computer-music heritage and DEC computing history.

## Inspiration: CSIRAC (1950–1951)

Australia's CSIR Mk 1, later renamed CSIRAC, pioneered real-time music on a digital computer. Programmer Geoff Hill used timed electrical pulses sent to a loudspeaker rather than a modern synthesiser. The machine performed Kenneth J. Alford's 1914 *Colonel Bogey March* at the Sydney Conference of Automatic Computing Machines in 1951 (the Victorian Heritage Register dates the conference to 7–9 August). No known contemporary recording of that performance survives. Paul Doornbusch and collaborators reconstructed its sound through surviving paper tapes, technical documentation and engineers' knowledge.

The first ten seconds of our demo are a deliberately austere, monophonic GM square-wave interpretation of the familiar march, informed by the historical account and public-domain score. This is not a transcription of the ABC audio or Doornbusch's reconstruction, nor a cycle-accurate model of CSIRAC. The next eight seconds develop the tune into a layered electronic march, with synth bass, digital chirps, relay clicks, tape-drive motor pitch sweeps and percussion. Then the existing Machine Room Edition carries the listener through DEC minicomputers, VAX/VMS, Alpha and the networked future. No original recordings or samples are embedded.

| Time | Section |
|---|---|
| 0:00–0:10 | CSIRAC — unaccompanied square-wave Colonel Bogey motif |
| 0:10–0:18 | Electronic expansion — melody, bass, clicks, whirs and digital pulses |
| 0:18 onward | Original Machine Room Edition, preserved |

GM1, SMF format 1, 10 tracks, 96 PPQN, 65,274 bytes, 188.075 seconds, 6,125 note-ons; peak 11 simultaneous MIDI notes (not a hardware partial count). No GS-specific sounds added. Target Roland SC-55 and dedicated AlphaStation Pico 2. Structural validation checks matched note events and confirms only one melodic track sounds before 10 seconds. Audible fidelity and physical SC-55/OpenVMS playback remain to be tested.

Rebuild from this directory: `node CSIRAC.js ../MACHINE/ACMSDEMO.MID ACMSDEMO.MID`. Transfer in binary mode and use MIDIPLAY or MIDIVIS as described in the project README. Prior editions remain unchanged.

## Historical references

- [University of Melbourne — The music of CSIRAC](https://cis.unimelb.edu.au/about/history/csirac/music)
- [Paul Doornbusch — CSIRAC: The First Computer to Play Music](https://www.doornbusch.net/csirac.html)
- [ABC Science Show — Recreating the first digital computer music](https://www.abc.net.au/listen/programs/scienceshow/recreating-the-first-digital-computer-music/11227382)
- [Victorian Heritage Register — CSIRAC](https://vhd.heritagecouncil.vic.gov.au/places/114928)
- [Kenneth J. Alford — Colonel Bogey March, public-domain score](https://imslp.org/wiki/Colonel_Bogey_March_(Alford%2C_Kenneth_J.))
- [The sounds of DEC mini-computers](https://www.youtube.com/watch?v=aGOM7SozBJk)
