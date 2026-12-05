# DEC AlphaStation 255 — OpenVMS 7.3 Serial MIDI Port

Native DEC C port of the TRS-80 MIDIPLAY host for the existing Pico 2 USB MIDI coprocessor. Target: OpenVMS Alpha V7.3, DEC C, Roland SC-55 (GM1). Development source, not yet compiled or tested on OpenVMS.

## Architecture

```
AlphaStation 255 / MIDIPLAY.EXE
  | SYS$ASSIGN + SYS$QIOW / TTDRIVER
  | COM1 / TTB0: DB9 RS-232, 19200 8N1, no flow control
MAX3232 (3.3 V) <-> Pico 2 UART1 GP4/GP5
  | USB host / LEKATO USB MIDI
  | DIN MIDI OUT
Roland SC-55
```

No changes to the Pico firmware or TRS-80 projects. The Pico owns SMF parsing, tempo, scheduling and MIDI output. Do not connect DB9 RS-232 directly to GPIO or a MIDI DIN socket. Verify the existing cable's TX/RX/GND and crossover against the AlphaStation DTE pinout.

## Prepare the port

COM1 (the first physical DB9 port) is the project default, normally `TTB0:` under OpenVMS Alpha V7.3 when the SRM console is set to graphics. If SRM uses a serial console, COM1 is `OPA0:` and must not be used for MIDI. From a separate console session, inspect `SHOW TERMINAL TTB0:` and `SHOW DEVICE/FULL TTB0:`. Confirm the physical mapping and that the port is unused before allocation. COM2 (`TTA0:`) is an optional alternative only.

Record the original port configuration. With suitable privileges, allocate and configure the unused port (some qualifiers require LOG_IO or PHY_IO):
```
$ ALLOCATE TTB0:
$ SET TERMINAL TTB0: /SPEED=19200 /EIGHT_BIT /NOPARITY -
  /NOECHO /PASTHRU /NOHOSTSYNC /NOTTSYNC /NOREADSYNC -
  /NOMODEM /NOCOMMSYNC /NOAUTOBAUD /TYPE_AHEAD /NOBROADCAST
$ SHOW TERMINAL TTB0:
```
Verify 8 data bits, no parity, one stop bit, no flow control. If a setting is rejected, use HELP SET TERMINAL on V7.3 and verify the resulting mode before connecting. Do not use /PERMANENT. The client does not change terminal modes. Restore the original settings and DEALLOCATE TTB0: after use.

## Build and run

```
$ @BUILD
$ MIDIPLAY :== $SYS$DISK:[]MIDIPLAY.EXE
$ MIDIPLAY "CANYON.MID" TTB0:
$! TTB0: is the default, so the device argument may be omitted.
$ MIDIPLAY "CANYON.MID"
```

Transfer MIDI files in binary mode, preserving exact byte length and use a suitable RMS binary/stream or fixed record format. Inspect DIRECTORY/FULL and compare the length/checksum to the original if upload fails. Format 0/1 PPQN, up to 256 KiB, subject to firmware limits. Wait for the Pico ready LED. Start with a short known-good file. Ctrl-C cancellation is best effort and must be checked on real VMS; after an ambiguous failure do not send more bytes, wait at least four seconds for the firmware watchdog and ready LED (or reset Pico if necessary).

## Wire protocol

19200 8N1 (or a matching 9600 firmware and port setting); no RTS/CTS or XON/XOFF. All values below hexadecimal.

- A5 -> 06 handshake.
- Four-byte little-endian file size, then big-endian CRC16 of size bytes -> 06.
- 42 + up to 128 file bytes + big-endian CRC16 of data only -> 06. Last block has implicit length. Retry only explicit 16 CRC rejection, never retry an ambiguous lost ACK.
- 50 -> 10 playing. Poll 3F roughly every 0.25 seconds to maintain the three-second firmware watchdog.
- 11 completed; 12 cancelled; 15 fault; 17 timeout. 18 cancels at a known command boundary. Never send cancel into a partially transmitted frame.
- CRC16/CCITT-FALSE: polynomial 1021, initial FFFF, no reflection or final XOR. Check vector 123456789 -> 29B1.

## References

Development baseline: OpenVMS Alpha V7.3 and DEC C; newer VSI documentation is supplementary, not evidence that a feature exists on V7.3.

- [VSI C User's Guide for OpenVMS](https://docs.vmssoftware.com/vsi-c-user-s-guide-for-openvms-systems/) — compiler, RMS, descriptors and system service calling conventions.
- [Original OpenVMS V7.3 documentation archive](http://odl.sysworks.biz/disk$vaxdocdec022/opsys/vmsos73/index.html) — historical baseline; archive was not accessible during this update.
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
