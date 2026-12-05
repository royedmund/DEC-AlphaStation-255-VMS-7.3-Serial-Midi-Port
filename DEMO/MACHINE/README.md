# Boot Sequence — Machine Room Edition

Revised main demo for ACMS and the AlphaStation project. Original [composition](../ACMSDEMO.MID) retained unchanged. Creative reference: [The Sounds of DEC Mini-Computers](https://www.youtube.com/watch?v=aGOM7SozBJk); audio could not be auditioned, so the effects are original MIDI approximations, not samples or exact transcriptions.

The first six tracks (tempo, lead, bass, arpeggio, harmony and brass) are preserved byte-for-byte. Tape motor whirs use GM Helicopter, pitch-bend and CC11 expression curves, alternating CC10 pan; terminal chirps use short square-wave pulses and pitch sweeps; relay/paper tape clicks use GM percussion claves and woodblocks. Additional sweep/Sci-Fi cues fill spare bars. Original rhythm is retained.

SMF format 1, ten tracks, 96 PPQN, 96 bars, 170.075 seconds, 61,731 bytes. 5,854 note-ons with matching note-offs, 2,573 pitch-bend events and 831 CC events. Peak 11 simultaneous MIDI notes (not measured SC-55 partial usage). GM1 only, no sampled audio or GS-specific messages. Hardware timing and timbre require verification on the SC-55. The additional control events increase wire traffic.

SHA256: `ef827afb3c0292f6ce600fa42fa3335c315c0387a7bd9ea16f940e9d23e73d31`

Reproduce: `node MACHINEFX.js ../ACMSDEMO.MID ACMSDEMO.MID` from this directory.

Transfer ACMSDEMO.MID in binary to OpenVMS and test with MIDIPLAY --CHECK, MIDIPLAY and MIDIVIS. The original and new arrangements are separate so their playback can be compared.
