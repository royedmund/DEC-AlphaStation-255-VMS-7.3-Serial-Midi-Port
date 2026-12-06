# DEC AlphaStation 255 — OpenVMS 7.3 Serial MIDI Port

Native DEC C port of the TRS-80 MIDIPLAY host for the existing Pico 2 USB MIDI coprocessor. Target: OpenVMS Alpha V7.3-1, Compaq C V6.5-001, Roland SC-55 (GM1). Native player, offline DECwindows visualiser and first MIDI playback verified on physical AlphaStation 255 hardware on 6 December 2026.

## Project inspiration — CSIRAC, CSIRO and Australia's computer-music heritage

**Primary demonstration: [CSIRAC Heritage Edition — ACMSDEMO.MID](DEMO/CSIRAC/ACMSDEMO.MID)** · [Download MIDI](https://raw.githubusercontent.com/royedmund/DEC-AlphaStation-255-VMS-7.3-Serial-Midi-Port/main/DEMO/CSIRAC/ACMSDEMO.MID) · [Musical arrangement, history and playback instructions](DEMO/CSIRAC/README.md)

This project is inspired by Australia's pioneering contribution to digital computing and computer music. Developed at the Radiophysics Laboratory in Sydney by the Council for Scientific and Industrial Research (CSIR, which became CSIRO in 1949), the CSIR Mk 1 — later known as CSIRAC — was Australia's first programmable digital computer. It ran its initial test program on 14 November 1949. Trevor Pearcey and Maston Beard developed the machine, and mathematician Geoff Hill programmed it to produce musical tones using timed electrical pulses.

In 1951, the computer publicly performed Kenneth J. Alford's *Colonel Bogey March*. CSIRAC is widely recognised as the first known digital computer to play music. Our DEC AlphaStation 255 / OpenVMS MIDI project celebrates that Australian achievement by bringing the same musical idea to a later generation of computing hardware.

### Boot Sequence: A Digital Odyssey — Electronic Warp / Celebration

The demonstration begins with ten seconds of simple monophonic square-wave music inspired by CSIRAC, develops the Colonel Bogey motif into increasingly joyful electronic pop with bright synth chords, octave bass, arpeggios, strings, brass, timpani and digital effects, includes five nostalgic dial-up modem handshakes starting at 0:26 and repeating every 26 seconds, each faster and more distorted than the last, all finishing before the coda, reaches a 192 BPM celebration, then gradually winds down and returns to the original unaccompanied motif. It is an independent tribute, not an exact historical audio reconstruction or an official commission from CSIRO or the Australian Computer Museum Society (ACMS).

Historical inspiration and further reading:

- [CSIRO — Our first computer turns 75 today!](https://www.csiro.au/news/All/Articles/2024/November/Our-first-computer-turns-75-today)
- [University of Melbourne — The music of CSIRAC](https://cis.unimelb.edu.au/about/history/csirac/music)
- [Museums Victoria — CSIRAC and the Radiophysics Laboratory](https://collections.museumsvictoria.com.au/articles/1489)
- [ABC Science Show — Recreating the first digital computer music](https://www.abc.net.au/listen/programs/scienceshow/recreating-the-first-digital-computer-music/11227382)
- [Australian Computer Museum Society](https://acms.org.au/)

The CSIRAC Heritage Edition is the sole current project demo. Earlier original and Machine Room arrangements have been retired from the current tree and remain available through Git history. See [DEMO/README.md](DEMO/README.md) for the current file and build instructions.

## Real hardware milestone — 6 December 2026

First successful MIDIPLAY playback on the physical AlphaStation 255 at 19200 baud using COM2/TTA0:, dedicated Pico 2 USB host and SC-55. Native MIDIVIS offline bars and radial modes work on DECwindows; remote display via Xming also demonstrated. See the [commissioning results](TEST-LOGS/2026-12-06.md). Live MIDI-driven graphics and transport reliability testing are next.

## Historical OpenVMS MIDI source

- [JAZZ/](JAZZ/) — original, unmodified Jazz 2.6b OpenVMS distribution and build notes; archive import is checksum-gated.
- [ROSEGARDEN/](ROSEGARDEN/) — original Rosegarden 2.1 VMS distribution and build notes; checksum-gated archive import.
- [TIMIDITY/](TIMIDITY/) — original TiMidity 0.2i and TiMidity++ 2.10.0 distributions and build notes; checksum-gated archive import.
- [JAZZ-PICO/](JAZZ-PICO/) — experimental Pico adapter, separate from the original distribution.

## Project direction — 6 December 2026

The AlphaStation 255 is our primary retro MIDI workstation platform: native OpenVMS C, DECwindows graphics, future GM1 recording, multitrack sequencing, editing and composition. The TRS-80 Model III retains its existing MIDI players, workstation experiments and real-time gaming/Star Siege role. The AlphaStation has its own dedicated Pico 2 and independently maintained firmware; the TRS-80 uses a different physical Pico 2 and separate firmware.

- [WORKSTATION.md](WORKSTATION.md): development roadmap, platform responsibilities and deferred PCI USB/native VMS MIDI driver research.
- [COMMISSIONING.md](COMMISSIONING.md): first hardware session, native build commands, serial baseline, high-speed test matrix and visualizer validation.
- [Successful firmware CI](https://github.com/royedmund/DEC-AlphaStation-255-VMS-7.3-Serial-Midi-Port/actions/runs/47530570671): portable protocol/firmware regression tests and all four dedicated experimental baud builds passed; Native compilation and first 19200-baud playback have since succeeded on the AlphaStation; higher speeds and live visualisation remain pending.

## Architecture

**Active development baseline: OpenVMS Alpha V7.3.** No operating system upgrade or native PCI USB driver is required for the current work. Follow [COMMISSIONING.md](COMMISSIONING.md) first, starting at 19200 baud with matching firmware before testing higher speeds.

```
AlphaStation 255 / MIDIPLAY.EXE
  | SYS$ASSIGN + SYS$QIOW / TTDRIVER
  | COM2 / TTA0: DB9 RS-232, 19200 8N1 baseline, no flow control
MAX3232 (3.3 V) <-> Pico 2 UART1 GP4/GP5
  | USB host / LEKATO USB MIDI
  | DIN MIDI OUT
Roland SC-55
```

The dedicated firmware source is maintained in [FIRMWARE/SRC](FIRMWARE/SRC). It was initially imported from the historical universal firmware but builds independently; no checkout of the TRS-80 repository is required. The Pico owns SMF parsing, tempo, scheduling and MIDI output. Do not connect DB9 RS-232 directly to GPIO or a MIDI DIN socket. Verify the existing cable's TX/RX/GND and crossover against the AlphaStation DTE pinout.

### Development architecture — V7.3 now, V8.3 optional future

```mermaid
flowchart TD
    A["DEC AlphaStation 255"]
    subgraph NOW["CURRENT DEVELOPMENT — OpenVMS Alpha V7.3"]
        B["Commission hardware and compile native DEC C"]
        C["MIDIPLAY / MIDIVIS<br/>RMS, QIO, AST, DECwindows Xlib"]
        D["Future workstation on V7.3<br/>Recording, sequencing, editing, mixer and visualisation"]
        E["Proposed common MIDI transport interface"]
        B --> C --> D --> E
    end
    A --> B
    subgraph SERIAL["PRIMARY TRANSPORT — RS-232 / Pico 2"]
        F["COM2 / TTA0: verified VMS terminal device<br/>19200 baseline; up to 115200 experimental"]
        G["MAX3232 / dedicated AlphaStation Pico 2 firmware"]
        H["USB-MIDI adapter / DIN MIDI"]
        F <--> G <--> H
    end
    E <--> F
    H <--> S["Roland SC-55 / GM1<br/>GAIA SH-01 controller for future input"]
    subgraph LATER["OPTIONAL LONG-TERM RESEARCH — OpenVMS Alpha V8.3"]
        I["Back up V7.3 and verify upgrade prerequisites"]
        J["Upgrade via V7.3-2 to V8.3"]
        K["Investigate compatible PCI USB controller and host stack"]
        L["Generic USB driver / SYS$UGDRIVER<br/>Investigate user-mode QIO"]
        M["Proposed native USB MIDI backend<br/>Class 1.0 packets, queues and timestamps"]
        I --> J --> K --> L --> M
    end
    D -. "Only after V7.3 workstation is stable; optional" .-> I
    E <-. "Optional future backend after validation" .-> M
    M <-.-> N["USB MIDI controller keyboard"]
    classDef current fill:#e4edf7,stroke:#54718e,color:#18334d
    classDef serial fill:#e1f0e8,stroke:#39745a,color:#163e2d
    classDef future fill:#f7eddc,stroke:#a47b3f,color:#62461c,stroke-dasharray: 5 3
    class A,B,C,D,E current
    class F,G,H,S serial
    class I,J,K,L,M,N future
```

**Current development:** OpenVMS Alpha V7.3 and native DEC C. Begin with the existing RS-232/Pico 2 interface and validate MIDIPLAY and MIDIVIS on the actual AlphaStation. Develop the integrated workstation on V7.3 without waiting for a USB upgrade. Recording, editing and the common transport abstraction are planned, not yet implemented on VMS.

**Optional long-term goal:** after the V7.3 workstation is stable, investigate an upgrade to V8.3 and native PCI USB MIDI. Dashed links denote optional, unvalidated future work; the RS-232/Pico 2 path remains available. PCI controller compatibility and USB stack operation on the AlphaStation 255 under V8.3 remain unverified. The TRS-80 is an independent project with its own Pico 2; the AlphaStation device is never shared.

The long-term USB research target is OpenVMS Alpha V8.3, not the current V7.3 installation. HP's V8.3 new-features documentation describes a generic USB driver with a $QIO API; however, the V8.3 Alpha software product description (SPD 82.35.14) limits officially supported USB hardware to the AlphaServer ES47, ES80 and GS1280, at low/full speed. The AlphaStation 255 is listed as an OS-supported model but not as a supported USB platform. PCI card and stack operation on this workstation therefore remain experimental.

For an in-place upgrade, the V8.3 release notes specify V7.3 -> V7.3-2 -> V8.3. Before attempting this much later, verify media, licensing, firmware, patches and DECwindows compatibility; preserve a bootable V7.3 backup and test the existing serial MIDI applications after each stage. Investigate the generic USB driver (SYS$UGDRIVER) and user-mode $QIO before considering a custom kernel-mode MIDI driver.

References: [V8.3 new features](https://wiki.vmssoftware.com/OpenVMS_Version_8.3), [HP SPD 82.35.14](https://manualzilla.com/doc/7031212/hp-openvms-8.3-1h1-user-s-manual), [V8.3 release notes](https://www.digiater.nl/openvms/doc/alpha-v8.3/83final/6677/OVMS_83_REL_NOTES.PDF), [USB generic driver reference (later VSI edition)](https://docs.vmssoftware.com/vsi-openvms-io-user-s-reference-manual/).


## Prepare the port

**COM2 (right-hand DB9, nearest the Ethernet connector) is the verified project default: `TTA0:`.** The physical pins 2–3 loopback test and first playback confirmed this mapping on OpenVMS Alpha V7.3-1. The original Digital AlphaStation 255 Family User Information manual (EK-VLLXA-UI-B01, Figure 2–2 and Table B–8) identifies COM2 as TTA0:. COM1 is not used by this project; TTB0: did not reach the connected COM2 device. The client retains explicit TTB0: selection only for independently verified dedicated hardware, and rejects OPA console devices.

### Verified prototype wiring

Use the 3.3 V-powered MAX3232 DB9-to-TTL module, not direct RS-232 to GPIO. With the tested module's TTL labels, connect TXD to Pico GP5 (physical pin 7, UART1 RX), RXD to GP4 (physical pin 6, UART1 TX), VCC to 3V3 OUT (pin 36), and GND to Pico GND (e.g. pin 8). DB9 signal ground is pin 5. Other module labels may differ; verify directions and cable wiring. LEKATO USB-MIDI connects to the dedicated Pico USB host, MIDI OUT to SC-55 MIDI IN. Supply USB host VBUS from a suitable single regulated 5 V source.

Initial handshake timeouts and intermittent FF replies were observed before successful upload and operator-confirmed playback. Scope captures showed A5 and return activity; serial reliability, exact error/retry counts, cancellation and higher-speed testing are still outstanding. See [commissioning log](TEST-LOGS/2026-12-06.md).

Record the original port configuration. With suitable privileges, allocate and configure the unused port (some qualifiers require LOG_IO or PHY_IO):
```
$ ALLOCATE TTA0:
$ SET TERMINAL TTA0: /SPEED=19200 /EIGHT_BIT /NOPARITY -
  /NOECHO /PASTHRU /NOHOSTSYNC /NOTTSYNC /NOREADSYNC -
  /NOMODEM /NOCOMMSYNC /NOAUTOBAUD /TYPE_AHEAD /NOBROADCAST
$ SHOW TERMINAL TTA0:
```
Verify actual transmit/receive speed, 8 data bits, no parity, one stop bit, no flow control. `@MIDI_ROOT:[000000]SETMIDI 19200` performs the same setup after a confirmation prompt. Only test faster rates with matching firmware after repeated baseline success. If a setting is rejected, use HELP SET TERMINAL on V7.3 and verify the resulting mode before connecting. Do not use /PERMANENT. The client does not change terminal modes. Restore the original settings and DEALLOCATE TTA0: after use.

## Windows 11 deployment and first native build

The operational commissioning system is OpenVMS Alpha V7.3-1 with Compaq C V6.5-001. Use FTP for deployment, Telnet for native compilation and diagnostics, and the concealed `MIDI_ROOT:` logical for project paths.

See [DEPLOYMENT.md](DEPLOYMENT.md) for the directory map, prompted FTP login and exact binary verification.

```powershell
.\DEPLOY-VMS.ps1 -FtpHost ALPHA_IP -VmsRoot 'DISK:[ACCOUNT.MIDI]' -Plan
.\DEPLOY-VMS.ps1 -FtpHost ALPHA_IP -VmsRoot 'DISK:[ACCOUNT.MIDI]'
```

```text
$ @MIDI_ROOT:[000000]BUILD PLAYER
$ @MIDI_ROOT:[000000]TEST
```

No Pico or sound module is required for these offline tests. Once they pass, verify physical COM2 and configure it using `@MIDI_ROOT:[000000]SETMIDI 19200`. The default BUILD mode is PLAYER; VISUAL explicitly builds both executables. FTP deployment, native compilation and offline diagnostics have passed on the actual machines.

## Build and run

`@MIDI_ROOT:[000000]BUILD PLAYER` builds the CLI and runs TESTPROTO; `@MIDI_ROOT:[000000]BUILD VISUAL` builds both native C applications. For a flat source directory use `@BUILD PLAYER LOCAL` or `@BUILD VISUAL LOCAL`. The original Jazz and Rosegarden kits will be built and tested unchanged before any Pico integration. Standalone MIDIPLAY and MIDIVIS remain maintained in this repository.

```
$ @MIDI_ROOT:[000000]BUILD PLAYER
$ MIDIPLAY :== $MIDI_ROOT:[MIDIPLAY]MIDIPLAY.EXE
$ MIDIPLAY "--TEST"
$ MIDIPLAY "--CHECK" "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID"
$ MIDIPLAY "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID" TTA0:
$! After baseline validation on the new firmware:
$ MIDIPLAY "--FAST" "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID"
$! TTA0: is the default, so the device argument may be omitted.
$ MIDIPLAY "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID"
```

Transfer MIDI files in binary mode, preserving exact byte length and use a suitable RMS binary/stream or fixed record format. Inspect DIRECTORY/FULL and compare the length/checksum to the original if upload fails. Format 0/1 PPQN, up to 256 KiB, subject to firmware limits. Wait for the Pico ready LED. Start with a short known-good file. Ctrl-C cancellation is best effort and must be checked on real VMS; after an ambiguous failure do not send more bytes, wait at least four seconds for the firmware watchdog and ready LED (or reset Pico if necessary).

## High-speed firmware (experimental)

The physical AlphaStation serial hardware supports up to 115200 baud (User Information EK-VLLXA-UI-B01, Appendix B, p. B-5); actual V7.3 driver support and signal integrity need real testing. The dedicated Alpha firmware is maintained locally in FIRMWARE/SRC, originally derived from historical commit `6779b30ee947b61c3238c7cd1d9640c177464752`. It adds explicit A6 1 KiB upload, nibble CRC, bounded bulk processing and faster telemetry pacing. A5 128-byte mode remains the initial baseline. Select a matching VMS port speed. Keep a known-good Alpha firmware backup. Higher serial speeds do not accelerate DIN MIDI or change song tempo.

Windows PowerShell, existing Pico SDK 2.3.0 installation:
```powershell
.\FIRMWARE\BUILD-PICO.ps1 -Baud 115200 -Clean
```
Output: `FIRMWARE/build-115200/PICO-VMS-115200.uf2`; script prints SHA256. [GitHub Actions](https://github.com/royedmund/DEC-AlphaStation-255-VMS-7.3-Serial-Midi-Port/actions) builds 19200/38400/57600/115200 variants with SHA256 and upstream revision. A build is not hardware validation.

With 8N1 and 128-byte blocks, theoretical payload ceiling excluding ACK turnaround is baud/10 * 128/131: ~1876 B/s at 19200, 3752 at 38400, 5627 at 57600 and 11255 at 115200. First establish baseline at 19200, then use the same SMF at each higher speed. Record throughput, retries, Pico UART faults, completion, repeated cold boots. Do not promote an unvalidated UF2.

## DEC C implementation

Both executables use the same preposted QIO receive, CRC, upload, SMF preflight and status-control code. `--CHECK` reports format, tracks, PPQN, file length and CRC without opening the serial port or X display; it checks chunk boundaries, not every event. The Pico validates the full event stream. `--FAST` selects A6/1024 explicitly; default A5/128. Never auto-retry after ambiguous I/O. The build explicitly uses /FLOAT=G_FLOAT so the single-precision LIB$WAIT argument is VAX F-floating. See [native build notes](NATIVE-BUILD.md).

- MIDIPLAY.C: native QIO transport, binary RMS file access, DCL foreign command, CRC-retry state machine, progress, approximate elapsed-wall-time upload rate and playback heartbeat.
- MIDIPROT.H: ANSI C89, explicit endian packing, CRC and SMF preflight; full parsing stays on Pico.
- TESTPROTO.C: portable protocol vectors; `BUILD.COM` also compiles and runs the tests. `MIDIPLAY --TEST` checks CRC without serial I/O.
- SETMIDI.COM: dedicated COM2 setup after operator confirmation.
- BUILD.COM: native C build. `@BUILD VISUAL` adds the Xlib executable.

This is OpenVMS Alpha V7.3, not VAX machine code. Source uses VAX-era C89 and common VMS system services; VAX device names, speeds, headers and linkage require separate testing. Baud is configured by DCL, not auto-detected. Transfer all C/H/COM/OPT files as text, and MIDI files as exact binary.

## DECwindows visualizer — MIDIVIS.EXE

```
$ @MIDI_ROOT:[000000]BUILD VISUAL
$ MIDIVIS :== $MIDI_ROOT:[MIDIVIS]MIDIVIS.EXE
$ MIDIVIS "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID"
$! Optional 1 KiB upload on matching new firmware:
$ MIDIVIS "--FAST" "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID"
```

### Offline graphics demo

From a DECterm on the AlphaStation's running DECwindows desktop (or a Telnet session with an authorised, working X display):

```text
$ MIDIVIS :== $MIDI_ROOT:[MIDIVIS]MIDIVIS.EXE
$ MIDIVIS "--DEMO"
```

The demo generates synthetic MIDI pitch-band velocity patterns, exercises the same double-buffered graphics, easing, peak indicators and resize handling as live playback, and labels the window as simulated. Press 1 for bars, 2 for radial vectors, Q/Esc or close the window to exit. It does not load a MIDI file, assign a serial device, issue serial QIO or require the Pico or sound module. No sound is generated. The ~30 FPS pacing is a target, not a measured refresh rate. If XOpenDisplay fails, run from DECterm or check the authorised DECwindows display setup. --CHECK remains a non-graphical SMF structural check.

Requires DECwindows Motif programming headers, a working X display and DECW$XLIBSHR. Use a graphics session or a correctly configured SET DISPLAY. On systems without DECwindows use MIDIPLAY.EXE.

MIDIVIS shares the file upload implementation with MIDIPLAY. Before upload it checks idle 70h -> 70h; if unavailable, use ordinary MIDIPLAY. During playback 71h requests a 17-byte response: status + 16 pitch-range velocities (0..127); no unsolicited bytes. Each band covers eight MIDI pitches; percussion channel 10 excluded. This is MIDI activity, not PCM audio amplitude or a spectrum analyser. Pico pacing is 1.5 ms/byte at 19200 and below, approximately two serial character times at higher baud, so query at roughly 15 Hz and interpolate toward targets at ~30 FPS. Status in each response is also the heartbeat. Frame rates are targets, not measured.

Asynchronous SYS$QIO preposts a complete read; its AST only publishes a flag. Foreground validates the IOSB and full frame, updates visual state and queues the next request. Exactly one outstanding response. Static IOSB/buffer lifetime extends through cancellation; no Xlib, stdio or heap calls from AST. This differs from continuously re-queuing raw MIDI because the Pico is a request/reply device, not a raw MIDI stream. A reply timeout aborts safely; no speculative cancellation after an ambiguous frame.

Xlib draws on an off-screen Pixmap and copies to the window via XCopyArea. Resize recreates the Pixmap; all graphics calls are foreground-only. Key 1: 16 coloured pitch bars with peaks. Key 2: rotating radial vectors and dots. Q/Esc/window close requests cancellation after a complete reply. No OpenGL or sound card required. Particle physics and projected 3D are future extensions, not implemented. Native build and both offline display modes have passed locally and via Xming; live telemetry and AST behaviour during playback still require physical testing.

## Wire protocol

115200 8N1 target (57600, 38400, 19200 or 9600 matching builds also possible); no RTS/CTS or XON/XOFF. All values below hexadecimal.

- A5 -> 06 handshake (128-byte blocks); A6 -> 06 selects 1024-byte blocks explicitly.
- Four-byte little-endian file size, then big-endian CRC16 of size bytes -> 06.
- 42 + up to the selected block size of file bytes + big-endian CRC16 of data only -> 06. Last block has implicit length. Retry only explicit 16 CRC rejection, never retry an ambiguous lost ACK.
- 50 -> 10 playing. Poll 3F roughly every 0.25 seconds to maintain the three-second firmware watchdog.
- 11 completed; 12 cancelled; 15 fault; 17 timeout. 18 cancels at a known command boundary. Never send cancel into a partially transmitted frame.
- CRC16/CCITT-FALSE: polynomial 1021, initial FFFF, no reflection or final XOR. Check vector 123456789 -> 29B1.

## References

- [Historical OpenVMS MIDI software research](HISTORICAL-MIDI.md) — Rosegarden 2.1, verified Jazz 2.6b Alpha/VAX port, TiMidity and TiMidity++ archive findings, potential external-player integration, licensing and verification limits.

- [AlphaStation 255 hardware manual](https://www.g8wrb.co.uk/useful-stuff/Dec/Alpha/AlphaStation-555/ek-vllxa-ui-b01.pdf) — Appendix B serial speeds and connectors.
- [DECwindows application programming guide](https://docs.vmssoftware.com/vsi-decwindows-motif-for-openvms-guide-to-application-programming/) — Xlib linkage and graphics programming.
- [Original MIDITRAK telemetry](https://github.com/royedmund/TRS-80-Model-III-Simple-Midi-Out/tree/main/MIDITRAK) — original graphical client.

Development baseline: OpenVMS Alpha V7.3 and DEC C; newer VSI documentation is supplementary, not evidence that a feature exists on V7.3.

- [VSI C User's Guide for OpenVMS](https://docs.vmssoftware.com/vsi-c-user-s-guide-for-openvms-systems/) — compiler, RMS, descriptors and system service calling conventions.
- [OpenVMS V7.3 documentation archive (mirror)](https://www.zx.net.nz/mirror/h30266.www3.hp.com/odl/vax/opsys/vmsos73/vmsos73/vmsos73.htm) — historical baseline.
- [OpenVMS FAQ — serial device mapping](https://www.vajhoej.dk/arne/vms/vmsfaq/vmsfaq_021.html)

- [Original MIDIPLAY](https://github.com/royedmund/TRS-80-Model-III-Simple-Midi-Out/tree/main/MIDIPLAY)
- [Universal firmware upload state machine](https://github.com/royedmund/TRS-80-Model-III-Workstation-Midi/blob/main/Pico2/OTG/firmware/upload.hpp)
- [Universal firmware player](https://github.com/royedmund/TRS-80-Model-III-Workstation-Midi/blob/main/Pico2/OTG/firmware/player.cpp)
- [OpenVMS V7.3 I/O reference](https://zx.net.nz/mirror/h30266.www3.hp.com/odl/vax/opsys/vmsos73/vmsos73/6136/6136pro_037.html)
- [OpenVMS I/O reference, terminal driver](https://docs.vmssoftware.com/vsi-openvms-io-user-s-reference-manual/)
- [DEC AlphaStation serial console FAQ](https://www.digiater.nl/openvms/freeware/v60/vmsfaq/vmsfaq_017.html)

## Acceptance checklist

1. Compile and link using DEC C on V7.3; confirm serial settings and QIO status.
2. Test with a known-good SMF and verify the Pico handshake, exact binary upload, GM playback and completion.
3. Test CRC rejection, disconnected interface, Ctrl-C and watchdog recovery.
4. Compare upload throughput to TRS-80 without altering firmware.
