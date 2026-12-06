$! TEST.COM - offline protocol and SMF preflight diagnostics.
$! @MIDI_ROOT:[000000]TEST [optional MIDI file]
$! No serial device allocation, QIO playback, display or privileged changes.
$ ON ERROR THEN EXIT $STATUS
$ ON CONTROL_Y THEN EXIT %X0000002C
$ IF F$TRNLNM("MIDI_ROOT") .EQS. "" THEN GOTO NO_ROOT
$ player = "MIDI_ROOT:[MIDIPLAY]"
$ midi = P1
$ IF midi .EQS. "" THEN midi = "MIDI_ROOT:[DEMO.CSIRAC]ACMSDEMO.MID"
$ IF F$SEARCH(player+"MIDIPLAY.EXE") .EQS. "" THEN GOTO NO_BUILD
$ IF F$SEARCH(player+"TESTPROTO.EXE") .EQS. "" THEN GOTO NO_BUILD
$ IF F$SEARCH(midi) .EQS. "" THEN GOTO NO_MIDI
$ SHOW SYSTEM/NOPROCESS
$ CC/VERSION
$ SHOW LOGICAL MIDI_ROOT
$ WRITE SYS$OUTPUT "Running portable protocol vectors on Alpha"
$ RUN 'player'TESTPROTO.EXE
$ midicheck := $MIDI_ROOT:[MIDIPLAY]MIDIPLAY.EXE
$ midicheck "--TEST"
$ WRITE SYS$OUTPUT "Checking SMF: ",midi
$ DIRECTORY/FULL 'midi'
$ midicheck "--CHECK" "''midi'"
$ WRITE SYS$OUTPUT "Offline checks passed. Compare file byte count and CRC with original."
$ WRITE SYS$OUTPUT "No serial or audio test was performed."
$ EXIT 1
$NO_ROOT:
$ WRITE SYS$ERROR "MIDI_ROOT is not defined."
$ EXIT %X0000002C
$NO_BUILD:
$ WRITE SYS$ERROR "Run @MIDI_ROOT:[000000]BUILD PLAYER first."
$ EXIT %X0000002C
$NO_MIDI:
$ WRITE SYS$ERROR "Missing MIDI file: ",midi
$ EXIT %X0000002C
