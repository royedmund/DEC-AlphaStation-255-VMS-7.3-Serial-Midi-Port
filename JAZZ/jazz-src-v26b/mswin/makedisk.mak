WXWIN=d:\wxwin
MSVC=d:\msvc
DISK=a:

all: disk

jazz.exe: jazzdll.dll x11\xlib.h sys\soundcar.h
	set include=$(WXWIN)\include\base;$(WXWIN)\include\msw;$(MSVC)\include
	nmake -f jazz.mak

jazzdll.dll: x11\xlib.h sys\soundcar.h
	nmake -f jazzdll.mak

x11\xlib.h:
	mkdir x11
	echo /* msvc is buggy */ > x11\xlib.h

sys\soundcar.h:
	mkdir sys
	echo /* msvc ist buggy */ > sys\soundcar.h

..\doc\jazz.hlp: ..\doc\jazz.rtf
	cd ..\doc
	hc jazz
	cd ..\mswin


..\changelo.txt: ..\changelo utod.exe
	copy ..\changelo ..\changelo.txt
	utod ..\changelo.txt
	
..\copying.txt: ..\copying utod.exe
	copy ..\copying ..\copying.txt
	utod ..\copying.txt

..\todo.txt: ..\todo utod.exe
	copy ..\todo ..\todo.txt
	utod ..\todo.txt

utod.exe : utod.c
	cl utod.c
	
disk: jazzdll.dll jazz.exe ..\doc\jazz.hlp utod.exe ..\copying.txt ..\todo.txt ..\changelo.txt
	copy $(WXWIN)\utils\winstall\bin\install.exe $(DISK)
	copy install.inf $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r $(WXWIN)\contrib\ctl3d\ctl3dv2.dll $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r ..\changelo.txt   $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r ..\copying.txt    $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r jazz2.cfg         $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r jazz3.cfg         $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r jazz.exe          $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r ..\doc\jazz.hlp   $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r ..\jazz.lsm       $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r ..\src\jazz.mid   $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r jazzdll.dll       $(DISK)
	$(WXWIN)\utils\winstall\bin\compress -r ..\todo.txt       $(DISK)
	copy ..\song\*.* $(DISK)

clean:
	del ..\changelo.txt
	del ..\todo.txt
	del ..\copying.txt
	del *.obj
	del jazzdll.dll
	del jazz.exe
	del utod.exe
