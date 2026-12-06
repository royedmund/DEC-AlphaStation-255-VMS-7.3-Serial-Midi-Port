$! SETMIDI.COM - dedicated COM2, OpenVMS Alpha V7.3-1.
$! @MIDI_ROOT:[000000]SETMIDI 19200
$! Keep the Pico disconnected until COM2 mapping is confirmed.
$! Never change console/OPA0 or apply /PERMANENT.
$ allocated = 0
$ ON ERROR THEN GOTO FAILED
$ ON CONTROL_Y THEN GOTO FAILED
$ rate = F$EDIT(P1,"TRIM")
$ IF rate .EQS. "" THEN rate = "19200"
$ IF (rate .NES. "115200") .AND. (rate .NES. "57600") .AND. -
     (rate .NES. "38400") .AND. (rate .NES. "19200") .AND. -
     (rate .NES. "9600") THEN EXIT %X0000002C
$ SHOW DEVICE/FULL TTA0:
$ SHOW TERMINAL TTA0:
$ INQUIRE confirm "Confirm unused physical COM2 and original settings recorded (YES/NO)"
$ IF F$EDIT(confirm,"UPCASE,TRIM") .NES. "YES" THEN EXIT %X0000002C
$ ALLOCATE TTA0:
$ allocated = 1
$ SET TERMINAL TTA0: /SPEED='rate' /EIGHT_BIT /NOPARITY -
  /NOECHO /PASTHRU /NOHOSTSYNC /NOTTSYNC /NOREADSYNC -
  /NOMODEM /NOCOMMSYNC /NOAUTOBAUD /TYPE_AHEAD /NOBROADCAST
$ SHOW TERMINAL TTA0:
$ WRITE SYS$OUTPUT "Verify speed and 8N1; match dedicated Pico firmware."
$ WRITE SYS$OUTPUT "Port allocated to this process. Run playback in this session."
$ WRITE SYS$OUTPUT "Restore original settings, then DEALLOCATE TTA0: when finished."
$ EXIT 1
$FAILED:
$ saved_status = $STATUS
$ SET NOON
$ IF allocated THEN DEALLOCATE TTA0:
$ WRITE SYS$ERROR "SETMIDI failed/interrupted. Inspect modes; restore original settings if changed."
$ IF saved_status .AND. 1 THEN saved_status = %X0000002C
$ EXIT saved_status
