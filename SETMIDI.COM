$! Configure dedicated COM1 after checking that TTB0: is NOT a console.
$! Run from a separate graphics/remote console. Record original settings.
$ ON ERROR THEN EXIT $STATUS
$ rate = P1
$ IF rate .EQS. "" THEN rate = "115200"
$ IF (rate .NES. "115200") .AND. (rate .NES. "57600") .AND. -
     (rate .NES. "38400") .AND. (rate .NES. "19200") .AND. -
     (rate .NES. "9600") THEN EXIT %X0000002C
$ SHOW DEVICE/FULL TTB0:
$ SHOW TERMINAL TTB0:
$ INQUIRE confirm "Is TTB0: confirmed unused physical COM1 (YES/NO)"
$ IF F$EDIT(confirm,"UPCASE,TRIM") .NES. "YES" THEN EXIT %X0000002C
$ ALLOCATE TTB0:
$ SET TERMINAL TTB0: /SPEED='rate' /EIGHT_BIT /NOPARITY -
  /NOECHO /PASTHRU /NOHOSTSYNC /NOTTSYNC /NOREADSYNC -
  /NOMODEM /NOCOMMSYNC /NOAUTOBAUD /TYPE_AHEAD /NOBROADCAST
$ SHOW TERMINAL TTB0:
$ WRITE SYS$OUTPUT "Verify actual speed and 8N1; match the Pico UF2."
$ WRITE SYS$OUTPUT "Restore original modes and DEALLOCATE TTB0: after use."
$ EXIT
