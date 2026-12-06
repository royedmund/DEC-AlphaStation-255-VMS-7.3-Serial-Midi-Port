# AlphaStation 255 — first commissioning session

Commissioning began on 6 December 2026: AlphaStation 255 booted OpenVMS Alpha V7.3-1; Compaq C V6.5-001, Telnet/FTP and both online serial devices confirmed. MIDI_ROOT is established. See [DEPLOYMENT.md](DEPLOYMENT.md). Native builds, physical COM1 identification and MIDI tests remain pending.

## 1. Hardware and operating system

- [ ] With power disconnected, inspect case, cables, fans, obvious damage, dust and signs of corrosion. If damage is present, resolve before energising; do not open the power supply.
- [ ] Connect known-good monitor/keyboard or appropriate console, then boot. Record SRM console mode and installed graphics, memory and storage.
- [x] Confirm OpenVMS version and C compiler version (V7.3-1, Compaq C V6.5-001).
- [ ] Check DECwindows programming headers and display for native visualiser.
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
- [ ] Build MIDIPLAY with `@MIDI_ROOT:[000000]BUILD PLAYER`, then MIDIVIS with `@MIDI_ROOT:[000000]BUILD VISUAL`. Use `--CHECK` on the original editors' binary SMF exports.

- [ ] Run DEPLOY-VMS.ps1 from Windows using the physical FTP root; transfer all sources as ASCII and verify ACMSDEMO.MID by binary round-trip SHA256.
- [ ] Run native build and record compiler/linker messages, even warnings. Test protocol without opening the serial port.

```text
$ @MIDI_ROOT:[000000]BUILD PLAYER
$ @MIDI_ROOT:[000000]TEST
$ MIDIPLAY :== $MIDI_ROOT:[MIDIPLAY]MIDIPLAY.EXE
```

## 3. First serial playback

- [ ] Identify the actual first physical DB9 port (COM1) and verify its VMS device name, expected TTB0: with graphics console. Do not use OPA0: or any active console.
- [ ] Record original terminal settings. Check the cable TX/RX/GND mapping and MAX3232 level conversion. Never wire RS-232 directly to Pico GPIO.
- [ ] Use the separate dedicated AlphaStation Pico 2 and its 19200 UF2. Do not reflash or reuse the TRS-80 Pico. Keep host and Pico baud identical.
- [ ] Configure verified COM1 to 19200 8N1, no flow control. Check actual settings. Wait for Pico USB-ready indication.
- [ ] Upload a short known-good SMF, listen on SC-55, confirm completion. Try cancel and repeat. On ambiguous failure stop sending bytes, wait at least four seconds and for ready LED, or reset the Pico.

```text
$ @MIDI_ROOT:[000000]SETMIDI 19200
$ MIDIPLAY "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID"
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

- [x] Native MIDIVIS build succeeded on OpenVMS Alpha V7.3-1 with Compaq C V6.5-001 (6 December 2026, operator transcript; previous revision).
- [ ] Rebuild with the new --DEMO option. Run from DECterm on the active desktop: `MIDIVIS "--DEMO"`. Verify bars, radial mode, resize, exit and responsiveness without serial hardware.
- [ ] Use matching experimental Visual firmware (70h/71h capability). Test MIDIVIS pitch bars and radial mode, resizing, Q/Esc and window close.
- [ ] Compare complete playback and Pico metrics with MIDIPLAY. Treat 30 FPS and 15 Hz telemetry as targets, not measured results.

```text
$ @MIDI_ROOT:[000000]BUILD VISUAL
$ MIDIVIS :== $MIDI_ROOT:[MIDIVIS]MIDIVIS.EXE
$ MIDIVIS "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID"
```

Stop at the first unresolved hardware, compiler or transport issue; diagnose it before introducing another variable. Save results in a new dated test log when actual tests are performed.
