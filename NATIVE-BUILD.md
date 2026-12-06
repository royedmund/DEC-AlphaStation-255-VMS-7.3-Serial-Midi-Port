# Native build and firmware v0.3

Current target: DEC AlphaStation 255, OpenVMS Alpha V7.3, Digital/DEC C, dedicated Pico 2. No dependency on the TRS-80 repository or its hardware. V8.3/native PCI USB is deferred.

## Firmware
The dedicated firmware source is in FIRMWARE/SRC. Build from Windows with Pico SDK 2.3.0:
```powershell
.\FIRMWARE\BUILD-PICO.ps1 -Baud 19200 -Clean
.\FIRMWARE\BUILD-PICO.ps1 -Baud 115200 -Clean
```
Or use the [Actions build](https://github.com/royedmund/DEC-AlphaStation-255-VMS-7.3-Serial-Midi-Port/actions) artifacts. Each rate has a UF2 and SHA256. The earlier v0.3 build [47530570671](https://github.com/royedmund/DEC-AlphaStation-255-VMS-7.3-Serial-Midi-Port/actions/runs/47530570671) succeeded at 19200, 38400, 57600 and 115200. Native VMS compilation and electrical testing are separate acceptance gates.

## C sources
Use [DEPLOYMENT.md](DEPLOYMENT.md) to transfer C/H/COM/OPT as ASCII and the demo as verified binary into the concealed MIDI_ROOT tree.
```text
$ @MIDI_ROOT:[000000]BUILD PLAYER
$ @MIDI_ROOT:[000000]TEST
$ MIDIPLAY :== $MIDI_ROOT:[MIDIPLAY]MIDIPLAY.EXE
```
The default build is PLAYER; VISUAL compiles both programs. For a flat directory use @BUILD PLAYER LOCAL or @BUILD VISUAL LOCAL. DECwindows headers and DECW$XLIBSHR are needed for VISUAL. /FLOAT=G_FLOAT retains F-floating float for LIB$WAIT. Native compilation with Compaq C V6.5-001 on V7.3-1 passed for PLAYER and VISUAL on 6 December 2026. The revised default device still needs a native rebuild; Linux CI is not a native Alpha/OpenVMS compiler.

After confirming COM2 (TTA0:) mapping and recording original modes, flash the dedicated 19200 UF2:
```text
$ @MIDI_ROOT:[000000]SETMIDI 19200
$ MIDIPLAY "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID" TTA0:
```
For the visualiser:
```text
$ @MIDI_ROOT:[000000]BUILD VISUAL
$ MIDIVIS :== $MIDI_ROOT:[MIDIVIS]MIDIVIS.EXE
$ MIDIVIS "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID" TTA0:
```
Run one application at a time. Match firmware speed, restore port settings and deallocate after testing. Increase baud only after baseline success. The optional "--FAST" flag selects A6/1024-byte blocks; normal A5/128 works with the same dedicated firmware. At 256 KiB, 2048 normal vs 256 fast blocks, or 87.5% fewer ACK exchanges; not eightfold wire throughput.

## Offline graphics diagnostic

From a DECterm on the active DECwindows desktop:
```text
$ MIDIVIS :== $MIDI_ROOT:[MIDIVIS]MIDIVIS.EXE
$ MIDIVIS "--DEMO"
```
Uses synthetic activity and the normal Pixmap renderer without a file, serial channel or Pico. Use 1/2 to switch modes, resize and Q/Esc/window close to exit. --CHECK does not open X11. Both offline display modes were demonstrated on actual AlphaStation hardware; remote Xming display was also demonstrated. Live playback graphics remain pending.

## Design and diagnostics
- MIDIPLAY.C: documented preposted asynchronous QIO receive, synchronous write, SYS$SYNCH, IOSB checks and explicit CRC retry. No speculative retry on timeout; wait for watchdog/ready.
- MIDIPROT.H: byte order, nibble CRC, header and chunk checks. --CHECK checks the bytes independently of serial/X11. Pico validates actual MIDI events.
- MIDIVIS.C: one async 17-byte response at a time; AST sets a flag only, foreground validates IOSB, interpolates MIDI velocity and draws in a Pixmap; no Xlib from AST. Trigonometric values reused per radial vector.
- TESTPROTO.C and FIRMWARE/SRC/test_vms_wire.cpp: C89 CRC/chunk vectors and direct C encoder vs C++ firmware upload tests; all other portable firmware regression tests remain enabled.
- Lessons from TiMidity: prepost I/O, preserve buffer lifetime, keep graphics away from I/O completion. From Jazz and Rosegarden: validate exact binary SMF exports, preserve RMS attributes, keep transport separate from editors. No third-party GPL source imported. Original historical kits are built without modifications first; experimental Jazz adapter is not part of this build.
- References: [V7.3 I/O User's Reference](https://zx.net.nz/mirror/h30266.www3.hp.com/odl/vax/opsys/vmsos73/vmsos73/6136/6136pro_037.html), [C User's Guide](https://docs.vmssoftware.com/vsi-c-user-s-guide-for-openvms-systems/), [historical research](HISTORICAL-MIDI.md).
