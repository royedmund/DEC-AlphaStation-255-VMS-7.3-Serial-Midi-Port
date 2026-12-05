# Microsoft Visual C++ generated build script - Do not modify

PROJ = JAZZDLL
DEBUG = 1
PROGTYPE = 1
CALLER = 
ARGS = 
DLLS = 
D_RCDEFINES = 
R_RCDEFINES = 
ORIGIN = MSVC
ORIGIN_VER = 1.00
PROJPATH = D:\JAZZ\MSWIN\
USEMFC = 0
CC = cl
CPP = cl
CXX = cl
CCREATEPCHFLAG = 
CPPCREATEPCHFLAG = 
CUSEPCHFLAG = 
CPPUSEPCHFLAG = 
FIRSTC =             
FIRSTCPP = JAZZDLL.CXX 
RC = rc
CFLAGS_D_WDLL = /nologo /G2 /Zp1 /W3 /Zi /ALw /YX /Od /D "_DEBUG" /D "_WINDOWS" /D "_WINDLL" /D "wx_msw" /I "d:\wxwin\include\msw" /I "d:\wxwin\include\base" /I "..\src" /I "..\mswin" /FR /GD /Fd"JAZZDLL.PDB" /Fp"JAZZDLL.PCH"
CFLAGS_R_WDLL = /nologo /Gs /G2 /Zp1 /W3 /ASw /YX /Ox /D "NDEBUG" /D "_WINDOWS" /D "_WINDLL" /FR /GD /Fp"JAZZDLL.PCH"
LFLAGS_D_WDLL = /NOLOGO /NOD /ALIGN:16 /ONERROR:NOEXE /CO
LFLAGS_R_WDLL = /NOLOGO /NOD /ALIGN:16 /ONERROR:NOEXE
LIBS_D_WDLL = oldnames libw commdlg shell olecli olesvr ldllcew mmsystem.lib  libw
LIBS_R_WDLL = oldnames libw commdlg shell olecli olesvr sdllcew mmsystem.lib  libw
RCFLAGS = /NOLOGO  
RESFLAGS = /NOLOGO  -t
RUNFLAGS = 
DEFFILE = JAZZDLL.DEF
OBJS_EXT = 
LIBS_EXT = 
!if "$(DEBUG)" == "1"
CFLAGS = $(CFLAGS_D_WDLL)
LFLAGS = $(LFLAGS_D_WDLL)
LIBS = $(LIBS_D_WDLL)
MAPFILE = nul
RCDEFINES = $(D_RCDEFINES)
!else
CFLAGS = $(CFLAGS_R_WDLL)
LFLAGS = $(LFLAGS_R_WDLL)
LIBS = $(LIBS_R_WDLL)
MAPFILE = nul
RCDEFINES = $(R_RCDEFINES)
!endif
!if [if exist MSVC.BND del MSVC.BND]
!endif
SBRS = JAZZDLL.SBR


JAZZDLL_DEP = d:\jazz\mswin\jazzdll.h


all:	$(PROJ).DLL $(PROJ).BSC

JAZZDLL.OBJ:	JAZZDLL.CXX $(JAZZDLL_DEP)
	$(CPP) $(CFLAGS) $(CPPCREATEPCHFLAG) /c JAZZDLL.CXX


$(PROJ).DLL::	JAZZDLL.OBJ $(OBJS_EXT) $(DEFFILE)
	echo >NUL @<<$(PROJ).CRF
JAZZDLL.OBJ +
$(OBJS_EXT)
$(PROJ).DLL
$(MAPFILE)
d:\msvc\lib\+
d:\msvc\mfc\lib\+
$(LIBS)
$(DEFFILE);
<<
	link $(LFLAGS) @$(PROJ).CRF
	$(RC) $(RESFLAGS) $@
	implib /nowep $(PROJ).LIB $(PROJ).DLL


run: $(PROJ).DLL
	$(PROJ) $(RUNFLAGS)


$(PROJ).BSC: $(SBRS)
	bscmake @<<
/o$@ $(SBRS)
<<
