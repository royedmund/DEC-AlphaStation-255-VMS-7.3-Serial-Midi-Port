# Windows 11 to OpenVMS Alpha deployment

Confirmed commissioning environment (6 December 2026): AlphaStation 255 233 MHz, OpenVMS Alpha V7.3-1, Compaq C V6.5-001, FTP and Telnet enabled. Physical COM2 (TTA0:) verified by loopback and first 19200-baud MIDI playback. Native builds and offline graphics have passed.

## Prepare once

In LOGIN.COM define a rooted logical, using the actual account's MIDI directory:
```text
$ DEFINE/TRANSLATION_ATTRIBUTES=CONCEALED MIDI_ROOT device:[account.MIDI.]
$ SET DEFAULT MIDI_ROOT:[000000]
$ CREATE/DIRECTORY [.COMMON]
$ CREATE/DIRECTORY [.MIDIPLAY]
$ CREATE/DIRECTORY [.MIDIVIS]
$ CREATE/DIRECTORY [.DEMO.CSIRAC]
```
Replace device and account; do not recreate existing directories. The root and these subdirectories must exist before deployment. No system logical or elevated privileges are needed to deploy/build.

## Deploy from Windows

Run PowerShell in the repository checkout. Windows 11 curl.exe is required (not the PowerShell curl alias). Replace ALPHA_IP and DISK:[ACCOUNT.MIDI] with your local values; FTP may not execute LOGIN.COM, so use a physical directory in FTP. The default FTP root [.MIDI] assumes login starts in the user's home directory.
```powershell
.\DEPLOY-VMS.ps1 -FtpHost ALPHA_IP -VmsRoot 'DISK:[ACCOUNT.MIDI]' -Plan
.\DEPLOY-VMS.ps1 -FtpHost ALPHA_IP -VmsRoot 'DISK:[ACCOUNT.MIDI]'
```
- Plan checks all local inputs and prints destinations without connecting.
- Password is prompted for once; passed to curl on stdin, not in command arguments or a file. FTP itself is plaintext; keep it on a trusted LAN, no internet exposure.
- Native VMS CWD syntax is URL-encoded; curl singlecwd sends the full VMS directory. Uses passive FTP (PASV); use -Active only if needed and permitted by the firewall.
- C/H/COM/OPT use ASCII transfer; ACMSDEMO.MID uses binary and is downloaded again and checked against local SHA256.
- Existing empty directories are supported without a listing preflight. Each transfer checks its own destination; scripts are sent last. Stops on first failure; no automatic retries or deletion of VMS file versions. A partial upload is possible; do not build after a failed deployment. Correct the issue and rerun.
- -PlayerOnly skips MIDIVIS source. No firmware flashing or historical package installation.

| Logical directory | Deployed files |
|---|---|
| MIDI_ROOT:[000000] | BUILD.COM, SETMIDI.COM, TEST.COM |
| MIDI_ROOT:[COMMON] | MIDIPROT.H |
| MIDI_ROOT:[MIDIPLAY] | MIDIPLAY.C, TESTPROTO.C |
| MIDI_ROOT:[MIDIVIS] | MIDIVIS.C, MIDIVIS.H, MIDIVIS.OPT |
| MIDI_ROOT:[DEMO.CSIRAC] | ACMSDEMO.MID |

## Compile and run offline diagnostics in Telnet

```text
$ @MIDI_ROOT:[000000]BUILD PLAYER
$ @MIDI_ROOT:[000000]TEST
```
BUILD defaults to PLAYER, compiles with Compaq C ANSI89 and G_FLOAT, and runs the protocol vectors. VISUAL builds both applications; requires DECwindows development headers and Xlib. TEST runs TESTPROTO, MIDIPLAY --TEST and --CHECK (default CSIRAC demo), and prints file attributes. Check byte count against the deployment output. No serial device is accessed by TEST. For a flat source directory, use @BUILD PLAYER LOCAL or @BUILD VISUAL LOCAL.

## Hardware commissioning (separate stage)

Confirm physical COM2 mapping, record original modes, and use the matching dedicated AlphaStation Pico firmware at 19200. Configure the unused TTA0: from the Telnet session that will run playback; approve the prompt only after verification:
```text
$ @MIDI_ROOT:[000000]SETMIDI 19200
$ MIDIPLAY :== $MIDI_ROOT:[MIDIPLAY]MIDIPLAY.EXE
$ MIDIPLAY "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID" TTA0:
```
Restore the recorded terminal modes and DEALLOCATE TTA0: when finished. No permanent mode changes. SETMIDI attempts to deallocate after a configuration error; it does not guess the original modes. Use minimal authorised privileges if the terminal driver requires them. Do not allocate a console device.

Status: Windows FTP deployment, exact MIDI round-trip verification, native player/visual builds and offline diagnostics have passed. First MIDIPLAY playback succeeded; live MIDIVIS, repeatability and higher rates remain to be tested. The new default-device revision needs a native rebuild. If TTA0: is already allocated and correctly configured in the current process, do not allocate it again.
