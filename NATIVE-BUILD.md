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
Transfer .C, .H, .COM and .OPT as text; .MID as binary. Use a separate VMS directory. Preserve file types.
```text
$ @BUILD
$ MIDIPLAY :== $SYS$DISK:[]MIDIPLAY.EXE
$ MIDIVIS :== $SYS$DISK:[]MIDIVIS.EXE
$ MIDIPLAY "--TEST"
$ MIDIPLAY "--CHECK" "CANYON.MID"
```
The default build compiles both programs; @BUILD PLAYER works without DECwindows. @BUILD VISUAL is an alias for both. DECwindows development headers and DECW$XLIBSHR are required for MIDIVIS. /FLOAT=G_FLOAT keeps float in F-floating format for LIB$WAIT. Build and link on V7.3; Linux CI is NOT an Alpha/OpenVMS compiler.

After confirming COM1 mapping and original settings, flash the dedicated 19200 UF2 and:
```text
$ @SETMIDI 19200
$ MIDIPLAY "CANYON.MID"
$ MIDIVIS "CANYON.MID"
$ MIDIPLAY "--FAST" "CANYON.MID"
$ MIDIVIS "--FAST" "CANYON.MID"
```
Run one application at a time. Match firmware speed and SETMIDI argument, restore port settings after testing. Increase baud in steps only after success. Fast mode uses A6 and 1024-byte blocks; normal A5/128 works with the same dedicated firmware. At a 256 KiB payload, 2048 normal blocks vs 256 fast blocks, 87.5% fewer ACK exchanges. Not an eightfold increase in wire throughput. At 115200 the ideal payload limit before ACK turnaround is approximately 11486 B/s (1024/1027 * 11520).

## Design and diagnostics
- MIDIPLAY.C: documented preposted asynchronous QIO receive, synchronous write, SYS$SYNCH, IOSB checks and explicit CRC retry. No speculative retry on timeout; wait for watchdog/ready.
- MIDIPROT.H: byte order, nibble CRC, header and chunk checks. --CHECK checks the bytes independently of serial/X11. Pico validates actual MIDI events.
- MIDIVIS.C: one async 17-byte response at a time; AST sets a flag only, foreground validates IOSB, interpolates MIDI velocity and draws in a Pixmap; no Xlib from AST. Trigonometric values reused per radial vector.
- TESTPROTO.C and FIRMWARE/SRC/test_vms_wire.cpp: C89 CRC/chunk vectors and direct C encoder vs C++ firmware upload tests; all other portable firmware regression tests remain enabled.
- Lessons from TiMidity: prepost I/O, preserve buffer lifetime, keep graphics away from I/O completion. From Jazz and Rosegarden: validate exact binary SMF exports, preserve RMS attributes, keep transport separate from editors. No third-party GPL source imported. Original historical kits are built without modifications first; experimental Jazz adapter is not part of this build.
- References: [V7.3 I/O User's Reference](https://zx.net.nz/mirror/h30266.www3.hp.com/odl/vax/opsys/vmsos73/vmsos73/6136/6136pro_037.html), [C User's Guide](https://docs.vmssoftware.com/vsi-c-user-s-guide-for-openvms-systems/), [historical research](HISTORICAL-MIDI.md).
