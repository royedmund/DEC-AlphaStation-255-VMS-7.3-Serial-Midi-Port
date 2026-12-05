# Rosegarden 2.1 — original OpenVMS distribution

Patrick Moreau's January 1998 Alpha/VAX port. Original source, binaries, documentation and native VMS procedures are kept unchanged. The authoritative archive is `rosegarden-21.zip`; extract on VMS using a VMS-aware Info-ZIP UNZIP to preserve RMS record attributes. Git-extracted files are byte-for-byte copies for browsing, not a substitute for VMS extraction.

- SHA256: a5ca5e33f7f8d9438f21e8636a0fa2c018a3510ac5b19ecdfdb3f7d8e9a67d32
- 479 entries, 441 files.
- Original code under `rosegarden-2_1_orig/`.
- Original prerequisites: DEC C and X11R5 Xaw/Xmu. Review AAA_VMS.NOTES and the actual SETUP_VMS.COM and MAKE_AXP.COM before building.
- Native OpenVMS Alpha V7.3 testing is outstanding. First build without modification, export an SMF and use standalone MIDIPLAY or MIDIVIS. Future Pico integration will be separate; do not patch the original tree.

Original copyright and GPL notices are preserved in the kit. See [HISTORICAL-MIDI.md](../HISTORICAL-MIDI.md).
