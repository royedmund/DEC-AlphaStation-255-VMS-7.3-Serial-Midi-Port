# Boot Sequence: A Digital Odyssey

## Primary demonstration — CSIRAC Heritage Edition

**[ACMSDEMO.MID](CSIRAC/ACMSDEMO.MID)** — Electronic Warp / Celebration, an independent musical tribute to CSIRAC, CSIRO's pioneering computing research, the [Australian Computer Museum Society](https://acms.org.au/) and DEC computing heritage.

Inspired by [CSIRO's first computer](https://www.csiro.au/news/All/Articles/2024/November/Our-first-computer-turns-75-today) and its 1951 performance of Colonel Bogey. The music develops from an unaccompanied square-wave motif through increasingly joyful electronic pop and an orchestral jubilee at 192 BPM, with five progressively faster and more distorted dial-up modem handshakes starting at 0:26 and repeating every 26 seconds, all finishing before the coda, before gradually winding down to the exact opening melody.

| File | Purpose |
|---|---|
| [CSIRAC/ACMSDEMO.MID](CSIRAC/ACMSDEMO.MID) | Canonical demonstration MIDI |
| [CSIRAC/CSIRAC.js](CSIRAC/CSIRAC.js) | Reproducible Node.js generator |
| [CSIRAC/README.md](CSIRAC/README.md) | History, musical structure and detailed specifications |

GM1, SMF format 1, 17 tracks, 96 PPQN, 55,207 bytes, 152.493 seconds. Target Roland SC-55 and dedicated AlphaStation Pico 2. Peak 15 simultaneous MIDI notes, not a hardware partial count.

Earlier original and Machine Room arrangements are retired from the current tree. Duplicate copies of the current CSIRAC MIDI have been removed; the original files and prior revisions remain in Git history. Historical MIDI software distributions elsewhere in the repository are separate and unchanged.

## Playback and rebuilding

Transfer `CSIRAC/ACMSDEMO.MID` in binary mode, preserving the 8.3 filename `ACMSDEMO.MID`. Follow the [commissioning instructions](../COMMISSIONING.md) and [main project README](../README.md) before running:

```text
$ MIDIPLAY "--CHECK" "ACMSDEMO.MID"
$ MIDIPLAY "ACMSDEMO.MID"
$ MIDIVIS "ACMSDEMO.MID"
```

Optional `--FAST` on validated matching firmware. The MIDI passed structural validation; physical OpenVMS and SC-55 playback remain to be tested.

Rebuild from the `DEMO/CSIRAC` directory: `node CSIRAC.js ACMSDEMO.MID`.
