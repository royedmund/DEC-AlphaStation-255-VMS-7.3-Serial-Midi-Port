# Boot Sequence: A Digital Odyssey

**Primary demonstration:** [CSIRAC Heritage Edition](CSIRAC/README.md) — [ACMSDEMO.MID](CSIRAC/ACMSDEMO.MID), inspired by Australia's first digital computer music. Ten-second monophonic Colonel Bogey introduction, followed by progressively faster electronic-pop and orchestral variations of the same motif, a 188 BPM climax, and an abrupt return to the exact monophonic opening.

**Previous arrangement:** [Machine Room Edition](MACHINE/README.md). Original score below retained unchanged.

## Original arrangement (retained for comparison)

Original demo composition for the AlphaStation MIDI workstation, a tribute to the [Australian Computer Museum Society](https://acms.org.au/) (ACMS), Digital Equipment Corporation, PDP-1, PDP-8, PDP-11, VAX/VMS and Alpha. An independent tribute, not an official ACMS commission or anthem.

**ACMSDEMO.MID** — Standard MIDI File format 1, 10 tracks, 96 PPQN, 96 bars, 2:50.075, 38,616 bytes. General MIDI Level 1; Roland SC-55 target. 4,554 note-ons, peak 11 simultaneous MIDI note events (not a measured partial count). No GS-specific bank changes or SysEx. GM patches and pitch bend emulate paper tape, tape drives, computer pulses, terminal bleeps and futuristic sweeps; not authentic machine recordings. 8.3 filename, below 256 KiB Pico limit.

| Bar | Section | BPM |
|---:|---|---:|
| 1 | Power on / paper tape | 124 |
| 9 | PDP-1 and PDP-8 — logic and pulses | 132 |
| 25 | PDP-11 — the machine room | 136 |
| 41 | VAX/VMS — cluster online | 140 |
| 57 | Alpha — rising clock | 136 |
| 73 | 2000s — networked future | 144 |
| 89 | ACMS — keep history alive | 138 |
| 95 | System shutdown | 120 |

For the primary demonstration, transfer `CSIRAC/ACMSDEMO.MID` in binary mode (all editions use the same 8.3 filename, so select the intended directory). After commissioning the dedicated Pico and verifying the matching serial settings:

```text
$ MIDIPLAY "--CHECK" "ACMSDEMO.MID"
$ MIDIPLAY "ACMSDEMO.MID"
$ MIDIVIS "ACMSDEMO.MID"
```

Optional --FAST on the validated matching firmware. Use the same file for all speeds. The file was parsed and checked for matched note-on/off events; SC-55 playback and OpenVMS testing are still pending. Rebuild deterministically using Node.js: `node ACMSDEMO.js`.

SHA256: `3dc7d70f63bf606266a8e26872df14693db91074a7678d9137dfc576f4e7c573`
