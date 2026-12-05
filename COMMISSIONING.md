# AlphaStation 255 — first commissioning session

Planned after retrieval from storage. This is a checklist, not a report of completed physical tests.

## 1. Hardware and operating system

- [ ] With power disconnected, inspect case, cables, fans, obvious damage, dust and signs of corrosion. If damage is present, resolve before energising; do not open the power supply.
- [ ] Connect known-good monitor/keyboard or appropriate console, then boot. Record SRM console mode and installed graphics, memory and storage.
- [ ] Confirm OpenVMS version and DEC C version. Check DECwindows installation and display.
- [ ] Back up important system/user data before making system changes.

```text
$ SHOW SYSTEM
$ WRITE SYS$OUTPUT F$GETSYI("VERSION")
$ SHOW MEMORY
$ SHOW DEVICE D
$ CC/VERSION
$ SHOW DISPLAY
$ SHOW DEVICE T
$ SHOW DEVICE/FULL TTB0:
$ SHOW TERMINAL TTB0:
```

If a command or qualifier is unavailable, use the installed V7.3 HELP and record the exact error. Do not change console configuration just to satisfy an assumed device name.

## 2. Establish original application baselines and build native software

- [ ] Build and run the unmodified Jazz 2.6b and Rosegarden 2.1 kits in separate directories. Preserve original ZIPs and record historical library prerequisites; no Pico modifications yet.
- [ ] Build MIDIPLAY and MIDIVIS with `@BUILD` (or `@BUILD PLAYER` when Xlib headers are unavailable). Use `--CHECK` on the original editors' binary SMF exports.

- [ ] Transfer MIDIPLAY.C, MIDIPROT.H, TESTPROTO.C, BUILD.COM, SETMIDI.COM and the MIDIVIS.C/H/OPT files as text. Transfer a small known-good .MID file in binary, verify exact length.
- [ ] Run native build and record compiler/linker messages, even warnings. Test protocol without opening the serial port.

```text
$ @BUILD
$ MIDIPLAY :== $SYS$DISK:[]MIDIPLAY.EXE
$ MIDIPLAY --TEST
$ MIDIPLAY --CHECK "CANYON.MID"
```

## 3. First serial playback

- [ ] Identify the actual first physical DB9 port (COM1) and verify its VMS device name, expected TTB0: with graphics console. Do not use OPA0: or any active console.
- [ ] Record original terminal settings. Check the cable TX/RX/GND mapping and MAX3232 level conversion. Never wire RS-232 directly to Pico GPIO.
- [ ] Use the separate dedicated AlphaStation Pico 2 and its 19200 UF2. Do not reflash or reuse the TRS-80 Pico. Keep host and Pico baud identical.
- [ ] Configure verified COM1 to 19200 8N1, no flow control. Check actual settings. Wait for Pico USB-ready indication.
- [ ] Upload a short known-good SMF, listen on SC-55, confirm completion. Try cancel and repeat. On ambiguous failure stop sending bytes, wait at least four seconds and for ready LED, or reset the Pico.

```text
$ @SETMIDI 19200
$ MIDIPLAY "CANYON.MID"
```

SETMIDI assumes TTB0: has been verified; if not, do not run it. Restore original port modes and deallocate after testing or before changing baud. Do not apply permanent terminal settings.

## 4. Faster firmware

The [verified successful CI run](https://github.com/royedmund/DEC-AlphaStation-255-VMS-7.3-Serial-Midi-Port/actions/runs/47530570671) cross-compiled all four experimental baud variants and passed portable protocol tests. Download the matching artifact and check its SHA256. This is not Alpha hardware validation.

- [ ] Test experimental Visual firmware at 19200 first, then 38400, 57600, 115200 if the installed driver accepts each speed.
- [ ] Compare the same MIDI file, with no graphics initially. Test default A5 first, then explicit `--FAST` A6 mode at each verified speed. Test repeated cold boots, full completion, CRC retries, timeout and recovery.
- [ ] Save firmware version/hash, actual port mode, upload bytes, elapsed time, retries and Pico diagnostics.

| Baud | Actual configured speed | Payload B/s | CRC retries | UART faults | Playback/cancel | Notes |
|---:|---|---|---|---|---|---|
| 19200 baseline | | | | | | |
| 19200 Visual | | | | | | |
| 38400 | | | | | | |
| 57600 | | | | | | |
| 115200 | | | | | | |

## 5. DECwindows

- [ ] Confirm working X display and DECwindows development headers; compile/link and record any diagnostics.
- [ ] Use matching experimental Visual firmware (70h/71h capability). Test MIDIVIS pitch bars and radial mode, resizing, Q/Esc and window close.
- [ ] Compare complete playback and Pico metrics with MIDIPLAY. Treat 30 FPS and 15 Hz telemetry as targets, not measured results.

```text
$ @BUILD VISUAL
$ MIDIVIS :== $SYS$DISK:[]MIDIVIS.EXE
$ MIDIVIS "CANYON.MID"
```

Stop at the first unresolved hardware, compiler or transport issue; diagnose it before introducing another variable. Save results in a new dated test log when actual tests are performed.
