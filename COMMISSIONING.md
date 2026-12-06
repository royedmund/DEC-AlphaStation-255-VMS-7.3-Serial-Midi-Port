# AlphaStation 255 — first commissioning session

Commissioning began on 6 December 2026: AlphaStation 255 booted OpenVMS Alpha V7.3-1; Compaq C V6.5-001, Telnet/FTP and both online serial devices confirmed. MIDI_ROOT is established. See [DEPLOYMENT.md](DEPLOYMENT.md). Native builds, COM2 loopback, offline graphics and first 19200-baud MIDI playback have passed. See [dated test log](TEST-LOGS/2026-12-06.md). Live visualisation and repeatability remain pending.

## 1. Hardware and operating system

- [ ] With power disconnected, inspect case, cables, fans, obvious damage, dust and signs of corrosion. If damage is present, resolve before energising; do not open the power supply.
- [ ] Connect known-good monitor/keyboard or appropriate console, then boot. Record SRM console mode and installed graphics, memory and storage.
- [x] Confirm OpenVMS version and C compiler version (V7.3-1, Compaq C V6.5-001).
- [x] Check DECwindows programming headers and display for native visualiser.
- [ ] Back up important system/user data before making system changes.

```text
$ SHOW SYSTEM
$ WRITE SYS$OUTPUT F$GETSYI("VERSION")
$ SHOW MEMORY
$ SHOW DEVICE D
$ CC/VERSION
$ SHOW DISPLAY
$ SHOW DEVICE T
$ SHOW DEVICE/FULL TTA0:
$ SHOW TERMINAL TTA0:
```

If a command or qualifier is unavailable, use the installed V7.3 HELP and record the exact error. Do not change console configuration just to satisfy an assumed device name.

## 2. Establish original application baselines and build native software

- [ ] Build and run the unmodified Jazz 2.6b and Rosegarden 2.1 kits in separate directories. Preserve original ZIPs and record historical library prerequisites; no Pico modifications yet.
- [x] Build MIDIPLAY with `@MIDI_ROOT:[000000]BUILD PLAYER`, then MIDIVIS with `@MIDI_ROOT:[000000]BUILD VISUAL`.
- [ ] Use `--CHECK` on the original editors' binary SMF exports.

- [x] Run DEPLOY-VMS.ps1 from Windows using the physical FTP root; transfer all sources as ASCII and verify ACMSDEMO.MID by binary round-trip SHA256.
- [x] Run native build and record compiler/linker messages, even warnings. Test protocol without opening the serial port.

```text
$ @MIDI_ROOT:[000000]BUILD PLAYER
$ @MIDI_ROOT:[000000]TEST
$ MIDIPLAY :== $MIDI_ROOT:[MIDIPLAY]MIDIPLAY.EXE
```

## 3. First serial playback

- [x] Identify physical COM2 (right-hand DB9 near Ethernet), verified TTA0: by pins 2–3 loopback and playback. Do not use OPA0: or any active console.
- [x] Record original terminal settings; corrected MAX3232 TTL TX/RX wiring and observed UART traffic. Never wire RS-232 directly to Pico GPIO.
- [ ] Verify stable logic levels and repeat cold-start handshake tests.
- [x] Use the separate dedicated AlphaStation Pico 2 and its 19200 UF2. Do not reflash or reuse the TRS-80 Pico. Keep host and Pico baud identical.
- [x] Configure verified COM2 to 19200 8N1, no flow control. Check actual settings. Wait for Pico USB-ready indication.
- [x] Upload ACMSDEMO.MID and obtain operator-confirmed musical playback at 19200 baud.
- [ ] Record completion, retry counts and repeatability; test cancel. On ambiguous failure stop sending bytes, wait at least four seconds and for ready LED, or reset the Pico.

```text
$ @MIDI_ROOT:[000000]SETMIDI 19200
$ MIDIPLAY "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID" TTA0:
```

SETMIDI now defaults to verified COM2 (TTA0:). If already allocated and configured in this process, skip SETMIDI. Restore original port modes and deallocate after testing or before changing baud. Do not apply permanent terminal settings.

## 4. Faster firmware

The [verified successful CI run](https://github.com/royedmund/DEC-AlphaStation-255-VMS-7.3-Serial-Midi-Port/actions/runs/47530570671) cross-compiled all four experimental baud variants and passed portable protocol tests. Download the matching artifact and check its SHA256. This is not Alpha hardware validation.

- [x] First playback using dedicated Visual-capable firmware at 19200.
- [ ] After repeatable baseline, test 38400, 57600, 115200 if the installed driver accepts each speed.
- [ ] Compare the same MIDI file, with no graphics initially. Test default A5 first, then explicit `--FAST` A6 mode at each verified speed. Test repeated cold boots, full completion, CRC retries, timeout and recovery.
- [ ] Save firmware version/hash, actual port mode, upload bytes, elapsed time, retries and Pico diagnostics.

| Baud | Actual configured speed | Payload B/s | CRC retries | UART faults | Playback/cancel | Notes |
|---:|---|---|---|---|---|---|
| 19200 baseline | 19200 input/output | Not recorded | Not recorded | Not recorded | Playback confirmed; cancel pending | A5, 128-byte blocks; initial timeout/FF |
| 19200 Visual | | | | | | |
| 38400 | | | | | | |
| 57600 | | | | | | |
| 115200 | | | | | | |

## 5. DECwindows

- [x] Native MIDIVIS build succeeded on OpenVMS Alpha V7.3-1 with Compaq C V6.5-001 (6 December 2026, operator transcript; previous revision).
- [x] Rebuilt with --DEMO; bars and radial mode demonstrated on physical AlphaStation desktop; bars also displayed via Xming.
- [ ] Quantify responsiveness, resize and exit behaviour; rebuild revised default-device source.
- [ ] Use matching experimental Visual firmware (70h/71h capability). Test MIDIVIS pitch bars and radial mode, resizing, Q/Esc and window close.
- [ ] Compare complete playback and Pico metrics with MIDIPLAY. Treat 30 FPS and 15 Hz telemetry as targets, not measured results.

```text
$ @MIDI_ROOT:[000000]BUILD VISUAL
$ MIDIVIS :== $MIDI_ROOT:[MIDIVIS]MIDIVIS.EXE
$ MIDIVIS "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID" TTA0:
```

Stop at the first unresolved hardware, compiler or transport issue; diagnose it before introducing another variable. Save results in a new dated test log when actual tests are performed.
