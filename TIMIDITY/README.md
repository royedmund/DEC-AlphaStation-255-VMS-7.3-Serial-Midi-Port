# TiMidity — original OpenVMS distributions

Historical software synthesis, not a replacement for the dedicated Pico 2 / Roland SC-55 hardware. Keep both original VMS releases unchanged for reference and optional software playback.

| Distribution | Original port | SHA256 |
|---|---|---|
| timidity-02i.zip | July 1997 | 2d6c3261d6376257e984d48ed93c91b483bb6236fc94306a7fc6775c7221f9d0 |
| TIMIDITYXX-2_10_050.zip | TiMidity++ 2.10.0, September 2000 | d1e9ce3087ec7f02baf21c297d51e1c925265db37f5d790e50894ace3bc3c3b2 |

**Import status:** TiMidity 0.2i archive and all 121 files are committed and verified. The exact supplied TiMidity++ 2.10.0 archive is not yet in GitHub: the available mirror ZIP has a different SHA256 and was rejected. To complete the import, copy the exact `TIMIDITYXX-2_10_050.zip` from the supplied original bundle into `TIMIDITY/`, commit it and rerun the historical import workflow (or run `python3 tools/import-historical-midi.py` locally). No alternate version was substituted.

Use VMS-aware Info-ZIP UNZIP on the authoritative ZIPs to retain RMS attributes. Extracted copies in Git are for source browsing. The original 0.2i kit includes 121 files; the 2.10.0 kit includes 422.

For 0.2i on Alpha with MMOV, consult AAA_NOTES.VMS, COMPILE_MMOV.COM and LINK_MMOV.COM; AMD audio alternatives are also included. For 2.10.0, consult AAA_VMS.NOTES; build INTERFACE, LIBARC, LIBUNIMOD and UTILS before TIMIDITY. Native V7.3/MMOV compatibility is not yet verified.

The supplied outer TIMIDITY.zip also includes a duplicate Freeware V4 bundle and five optional GUS patch/sample packs. Those separate sound packs are not imported automatically because their individual redistribution terms have not been reviewed. Original software kit copyright and GPL notices are retained. The original user-supplied archives remain the reference for these optional packs.

See [HISTORICAL-MIDI.md](../HISTORICAL-MIDI.md).
