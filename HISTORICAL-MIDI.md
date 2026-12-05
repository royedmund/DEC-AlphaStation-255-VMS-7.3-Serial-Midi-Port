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

## Jazz++

The upstream Jazz++ project documents Windows and Linux support and wxWindows/wxWidgets. No VAX or Alpha OpenVMS port has been verified; do not list it as an established VMS port without a period source archive or build record. It remains a UI reference only.

## Licensing and priorities

Rosegarden and TiMidity include GNU GPL license texts. Review the applicable license and individual sample redistribution terms before any source reuse or distribution. Prefer separate programs communicating through SMF files or an external-player interface; do not copy GPL code into the current project without a deliberate licensing decision.

First commission AlphaStation, build native MIDIPLAY and MIDIVIS and prove serial playback on V7.3. Then evaluate Rosegarden interoperability and optional TiMidity software synthesis. Keep independent native workstation development and optional V8.3 USB research as documented in WORKSTATION.md.

References:
- https://vmssoftware.com/community/freeware/
- https://jazzplusplus.sourceforge.net/
- https://timidity.sourceforge.net/
- Supplied archive freeware_readme.txt, aaa_vms.notes, and source files cited above.
