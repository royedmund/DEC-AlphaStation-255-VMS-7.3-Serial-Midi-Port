# Historical OpenVMS MIDI software — research notes

Reviewed 6 December 2026 from the supplied TIMIDITY.zip and ROSEGARDEN(1).zip archives. These are candidate references and interoperability experiments, not dependencies of MIDIPLAY or MIDIVIS. No third-party source, executables or samples have been copied into this repository.

## Rosegarden 2.1 (Patrick Moreau, January 1998)

Archive: rosegarden/rosegarden-21.zip, root rosegarden-2_1_orig. The freeware README and AAA_VMS.NOTES describe native Alpha VMS 6.2 and VAX VMS 6.1 binaries, notation editor, sequencer and Topbox launcher. The source includes SETUP_VMS.COM, MAKE_AXP.COM (the README calls it MAKE_ALPHA; check the actual filename after extraction), MAKE_VAX.COM, DEC C compile/link procedures, and a C MIDI file library (MIDI/SRC/FILE.C, TRACK.C, EVENT.C, VARLENNUMS.C). Rebuilding requires X11R5 Xaw and Xmu. The VMS port lacks Interlock editor/sequencer communication, has directory browser limitations, and has untested Tcl filters.

### Proposed interoperability experiment on V7.3

ROSEGARDEN.DAT defines Rosegarden*externalPlayer; SEQUENCER/SRC/MENU.C, Midi_ExternalPlayCB, saves a temporary SMF and launches the external player with LIB$SPAWN NOWAIT. Test manually exporting a binary SMF and opening it with MIDIPLAY first. Then try an external player resource or wrapper (MIDIPLAY or MIDIVIS) with an absolute executable specification, verifying the child inherits required symbols/display and can access the serial device. Avoid simultaneous player sessions. Do not assume parent-process terminal allocation grants subprocess access.

The historical VMS code declares VMScommandstr as a pointer without visible allocation before strcpy/strcat in Midi_ExternalPlayCB; review and fix bounded command construction, quoting, token count, temporary file lifecycle and AST cleanup in a separately licensed fork if required. No integration patch or native execution has been performed. External SMF playback is not live keyboard recording, synchronized editing or live MIDI transport.

## TiMidity

- timidity/timidity-02i.zip: TiMidity 0.2i VMS port dated 30 July 1997; DEC C 5.2 / VMS 6.2, Alpha MMOV 2.0 and AMD audio backends, VAX AMD builds, CLI. Notes describe asynchronous QIO double buffering and report about 20–30% CPU at 22.05 kHz stereo on AlphaStation 255/233, about 50% at 44.1 kHz after tuning (historical port-author measurements, not ours).
- TIMIDITY40.zip duplicates the original TiMidity freeware archive and patch sets.
- TIMIDITYXX-2_10_050.zip: internal notes identify TiMidity++ 2.10.0 VMS port, September 2000; Alpha MMOV 2.2, AMD output, VAX build, Motif and VT100 UI, sound spectrogram, mailbox IPC and GUS/SoundFont support (SoundFont not tested by port author). Build scripts and porting notes included. Historical documentation is partly inconsistent about Motif; inspect supplied executable and test.
- Relevant reference files: READMIDI.C, PLAYMIDI.C, DEC_A.C, AMD_A.C, MOTIF_C.C and other interface code. Useful as references for SMF timing, audio buffering and native UI patterns, not necessary for external SC-55 synthesis.
- Software synthesis and PCM/WAV output are distinct from our external hardware MIDI transport. Keep them optional. MMOV installation and audio-device support are unverified on our machine.

## Jazz 2.6b — verified OpenVMS port (18 August 1997)

The subsequently supplied JAZZ_V26B.zip confirms Patrick Moreau's genuine Alpha and VAX OpenVMS port of Jazz 2.6b, the historical predecessor of Jazz++. This corrects the earlier unverified-port entry. Outer freeware_readme.txt and inner jazz-v26b.zip (241 entries, root jazz-src-v26b/) document DEC C++ 5.0/5.2 and wxWindows 1.67 with Motif. Both Alpha and VAX executables, source, documentation, object ZIPs and demo MIDI files are present. The VMS port has no wxhelp contextual help; DOC/JAZZ.DOC is available instead.

- SRC/JAZZ.EXE (6,181,376 bytes), JAZZ.EXE_VAX (1,672,192 bytes), AXPOBJS.ZIP, VAXOBJS.ZIP.
- SRC/COMPILE_AXP.COM and LINK_AXP.COM are the actual Alpha build scripts. Adapt the hard-coded WX_INCLBASE, WX_INCLX and WX_LIB logical names to the installed wxWindows source/library. VMS_AXP_12.OPT links WX.OLB and DECwindows Motif/X11R5 shareable images. Preserve VMS RMS record attributes when extracting; several source/command files use variable-length records.
- The README says to copy [.SRC].JAZZ to SYS$LOGIN:JAZZ.CFG; the archive actually contains SRC/JAZZ.CFG. Test configuration lookup on the installed system.
- The historical kit supports track and event editing, piano roll, quantization, transpose, undo, harmony, random rhythms and GS sound editing. GS-specific functions must be reviewed against our GM1 baseline and SC-55 support.

### MIDI backend opportunity

SRC/CONFIG.H comments out DEV_SEQUENCER2 and DEV_MPU401, and SRC/JAZZ.CC initializes Midi to tNullPlayer. The VMS compile script defines VMS and wx_motif but enables neither Linux driver. SRC/PLAYER.H defines tNullPlayer with no-op output/play/stop and zero clock. Thus the supplied VMS source has editing but no functional hardware playback/recording backend; the port author recommends TiMidity for exported SMFs.

The abstract tPlayer (SRC/PLAYER.H, implemented in PLAYER.CC) exposes Installed, StartPlay, StopPlay, OutEvent (buffer-full retry contract), OutNow, OutBreak, GetRealTimeClock, FlushToDevice, AllNotesOff, recording buffers and optional thru methods. A future tVmsPicoPlayer could implement this interface in a separate GPL-compatible fork. This is a proposed integration, not existing code. Initial experiment: export a binary SMF from Jazz and play it with existing MIDIPLAY/MIDIVIS; later evaluate full transport, timing/clock, live MIDI input, queue backpressure, panic and stop/cancel. Do not assume the current file-upload protocol supplies synchronized per-event sequencing or arbitrary seeks.

```mermaid
flowchart TD
    J["Jazz 2.6b / DEC C++ / wxWindows Motif"]
    F["SMF export — first interoperability test"]
    P["MIDIPLAY / MIDIVIS — native DEC C"]
    V["Proposed tVmsPicoPlayer — later GPL-compatible fork"]
    Q["OpenVMS V7.3 QIO transport"]
    H["COM2 (TTA0:) / MAX3232 / Pico 2"]
    S["Roland SC-55 / GAIA SH-01"]
    J --> F --> P --> Q
    J -.-> V
    V -.-> Q
    Q <--> H <--> S
```

All Jazz experiments remain on V7.3 initially; no V8.3 or native USB dependency. No native compilation, binary execution or MIDI integration tested yet.

## Licensing and priorities

Rosegarden, TiMidity and Jazz include GNU GPL license texts (Jazz source headers specify GPL v2 or later). Review the applicable license and individual sample redistribution terms before any source reuse or distribution. Prefer separate programs communicating through SMF files or an external-player interface; do not copy GPL code into the current project without a deliberate licensing decision.

First commission AlphaStation, build native MIDIPLAY and MIDIVIS and prove serial playback on V7.3. Then evaluate Rosegarden interoperability and optional TiMidity software synthesis. Keep independent native workstation development and optional V8.3 USB research as documented in WORKSTATION.md.

References:
- https://vmssoftware.com/community/freeware/
- https://jazzplusplus.sourceforge.net/
- https://timidity.sourceforge.net/
- Supplied archive freeware_readme.txt, aaa_vms.notes, and source files cited above.
