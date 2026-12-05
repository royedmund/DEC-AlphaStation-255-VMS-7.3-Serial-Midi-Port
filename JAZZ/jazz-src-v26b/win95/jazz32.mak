# Microsoft Developer Studio Generated NMAKE File, Format Version 4.10
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Application" 0x0101

!IF "$(CFG)" == ""
CFG=jazz32 - Win32 Debug
!MESSAGE No configuration specified.  Defaulting to jazz32 - Win32 Debug.
!ENDIF 

!IF "$(CFG)" != "jazz32 - Win32 Release" && "$(CFG)" != "jazz32 - Win32 Debug"
!MESSAGE Invalid configuration "$(CFG)" specified.
!MESSAGE You can specify a configuration when running NMAKE on this makefile
!MESSAGE by defining the macro CFG on the command line.  For example:
!MESSAGE 
!MESSAGE NMAKE /f "Jazz32.mak" CFG="jazz32 - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "jazz32 - Win32 Release" (based on "Win32 (x86) Application")
!MESSAGE "jazz32 - Win32 Debug" (based on "Win32 (x86) Application")
!MESSAGE 
!ERROR An invalid configuration is specified.
!ENDIF 

!IF "$(OS)" == "Windows_NT"
NULL=
!ELSE 
NULL=nul
!ENDIF 
################################################################################
# Begin Project
# PROP Target_Last_Scanned "jazz32 - Win32 Debug"
MTL=mktyplib.exe
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "jazz32 - Win32 Release"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 0
# PROP BASE Output_Dir "Release"
# PROP BASE Intermediate_Dir "Release"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 0
# PROP Output_Dir "Release"
# PROP Intermediate_Dir "Release"
# PROP Target_Dir ""
OUTDIR=.\Release
INTDIR=.\Release

ALL : "$(OUTDIR)\Jazz32.exe"

CLEAN : 
	-@erase "$(INTDIR)\ABOUT.obj"
	-@erase "$(INTDIR)\COMMAND.obj"
	-@erase "$(INTDIR)\CTRLEDIT.obj"
	-@erase "$(INTDIR)\DIALOGS.obj"
	-@erase "$(INTDIR)\DYNARRAY.obj"
	-@erase "$(INTDIR)\EVENTS.obj"
	-@erase "$(INTDIR)\EVENTWIN.obj"
	-@erase "$(INTDIR)\FILTER.obj"
	-@erase "$(INTDIR)\GS_DLG1.obj"
	-@erase "$(INTDIR)\GS_DLG2.obj"
	-@erase "$(INTDIR)\GUITAR.obj"
	-@erase "$(INTDIR)\HARMONY.obj"
	-@erase "$(INTDIR)\HARMONYP.obj"
	-@erase "$(INTDIR)\HBANALYZ.obj"
	-@erase "$(INTDIR)\JAZZ.obj"
	-@erase "$(INTDIR)\Jazz.res"
	-@erase "$(INTDIR)\JAZZDLL.obj"
	-@erase "$(INTDIR)\MACTION.obj"
	-@erase "$(INTDIR)\MSTDFILE.obj"
	-@erase "$(INTDIR)\PIANOWIN.obj"
	-@erase "$(INTDIR)\PLAYER.obj"
	-@erase "$(INTDIR)\RANDOM.obj"
	-@erase "$(INTDIR)\RHYTHM.obj"
	-@erase "$(INTDIR)\SONG.obj"
	-@erase "$(INTDIR)\TOOLBAR.obj"
	-@erase "$(INTDIR)\TRACK.obj"
	-@erase "$(INTDIR)\TRACKWIN.obj"
	-@erase "$(INTDIR)\UTIL.obj"
	-@erase "$(INTDIR)\WINPLAY.obj"
	-@erase "$(OUTDIR)\Jazz32.exe"

"$(OUTDIR)" :
    if not exist "$(OUTDIR)/$(NULL)" mkdir "$(OUTDIR)"

# ADD BASE CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_WINDOWS" /YX /c
# ADD CPP /nologo /W3 /GX /O2 /I "d:\wx166\include\msw" /I "d:\wx166\include\base" /I "..\src" /I "..\mswin" /D "NDEBUG" /D "WIN32" /D "_WINDOWS" /D "wx_msw" /D WIN95=1 /D "MSVC" /YX"wx.h" /c
CPP_PROJ=/nologo /ML /W3 /GX /O2 /I "d:\wx166\include\msw" /I\
 "d:\wx166\include\base" /I "..\src" /I "..\mswin" /D "NDEBUG" /D "WIN32" /D\
 "_WINDOWS" /D "wx_msw" /D WIN95=1 /D "MSVC" /Fp"$(INTDIR)/Jazz32.pch" /YX"wx.h"\
 /Fo"$(INTDIR)/" /c 
CPP_OBJS=.\Release/
CPP_SBRS=.\.
# ADD BASE MTL /nologo /D "NDEBUG" /win32
# ADD MTL /nologo /D "NDEBUG" /win32
MTL_PROJ=/nologo /D "NDEBUG" /win32 
# ADD BASE RSC /l 0x407 /d "NDEBUG"
# ADD RSC /l 0x407 /i "d:\wx166\include\msw" /i "d:\wx166\contrib\fafa" /d "NDEBUG"
RSC_PROJ=/l 0x407 /fo"$(INTDIR)/Jazz.res" /i "d:\wx166\include\msw" /i\
 "d:\wx166\contrib\fafa" /d "NDEBUG" 
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
BSC32_FLAGS=/nologo /o"$(OUTDIR)/Jazz32.bsc" 
BSC32_SBRS= \
	
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:windows /machine:I386
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib winmm.lib ctl3d32.lib comctl32.lib /nologo /subsystem:windows /machine:I386
LINK32_FLAGS=kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib\
 advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib\
 odbccp32.lib winmm.lib ctl3d32.lib comctl32.lib /nologo /subsystem:windows\
 /incremental:no /pdb:"$(OUTDIR)/Jazz32.pdb" /machine:I386\
 /out:"$(OUTDIR)/Jazz32.exe" 
LINK32_OBJS= \
	"$(INTDIR)\ABOUT.obj" \
	"$(INTDIR)\COMMAND.obj" \
	"$(INTDIR)\CTRLEDIT.obj" \
	"$(INTDIR)\DIALOGS.obj" \
	"$(INTDIR)\DYNARRAY.obj" \
	"$(INTDIR)\EVENTS.obj" \
	"$(INTDIR)\EVENTWIN.obj" \
	"$(INTDIR)\FILTER.obj" \
	"$(INTDIR)\GS_DLG1.obj" \
	"$(INTDIR)\GS_DLG2.obj" \
	"$(INTDIR)\GUITAR.obj" \
	"$(INTDIR)\HARMONY.obj" \
	"$(INTDIR)\HARMONYP.obj" \
	"$(INTDIR)\HBANALYZ.obj" \
	"$(INTDIR)\JAZZ.obj" \
	"$(INTDIR)\Jazz.res" \
	"$(INTDIR)\JAZZDLL.obj" \
	"$(INTDIR)\MACTION.obj" \
	"$(INTDIR)\MSTDFILE.obj" \
	"$(INTDIR)\PIANOWIN.obj" \
	"$(INTDIR)\PLAYER.obj" \
	"$(INTDIR)\RANDOM.obj" \
	"$(INTDIR)\RHYTHM.obj" \
	"$(INTDIR)\SONG.obj" \
	"$(INTDIR)\TOOLBAR.obj" \
	"$(INTDIR)\TRACK.obj" \
	"$(INTDIR)\TRACKWIN.obj" \
	"$(INTDIR)\UTIL.obj" \
	"$(INTDIR)\WINPLAY.obj" \
	"..\..\Wx166\Lib\wx32.lib"

"$(OUTDIR)\Jazz32.exe" : "$(OUTDIR)" $(DEF_FILE) $(LINK32_OBJS)
    $(LINK32) @<<
  $(LINK32_FLAGS) $(LINK32_OBJS)
<<

!ELSEIF  "$(CFG)" == "jazz32 - Win32 Debug"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 1
# PROP BASE Output_Dir "Debug"
# PROP BASE Intermediate_Dir "Debug"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 1
# PROP Output_Dir "Debug"
# PROP Intermediate_Dir "Debug"
# PROP Target_Dir ""
OUTDIR=.\Debug
INTDIR=.\Debug

ALL : "$(OUTDIR)\Jazz32.exe"

CLEAN : 
	-@erase "$(INTDIR)\ABOUT.obj"
	-@erase "$(INTDIR)\COMMAND.obj"
	-@erase "$(INTDIR)\CTRLEDIT.obj"
	-@erase "$(INTDIR)\DIALOGS.obj"
	-@erase "$(INTDIR)\DYNARRAY.obj"
	-@erase "$(INTDIR)\EVENTS.obj"
	-@erase "$(INTDIR)\EVENTWIN.obj"
	-@erase "$(INTDIR)\FILTER.obj"
	-@erase "$(INTDIR)\GS_DLG1.obj"
	-@erase "$(INTDIR)\GS_DLG2.obj"
	-@erase "$(INTDIR)\GUITAR.obj"
	-@erase "$(INTDIR)\HARMONY.obj"
	-@erase "$(INTDIR)\HARMONYP.obj"
	-@erase "$(INTDIR)\HBANALYZ.obj"
	-@erase "$(INTDIR)\JAZZ.obj"
	-@erase "$(INTDIR)\Jazz.res"
	-@erase "$(INTDIR)\JAZZDLL.obj"
	-@erase "$(INTDIR)\MACTION.obj"
	-@erase "$(INTDIR)\MSTDFILE.obj"
	-@erase "$(INTDIR)\PIANOWIN.obj"
	-@erase "$(INTDIR)\PLAYER.obj"
	-@erase "$(INTDIR)\RANDOM.obj"
	-@erase "$(INTDIR)\RHYTHM.obj"
	-@erase "$(INTDIR)\SONG.obj"
	-@erase "$(INTDIR)\TOOLBAR.obj"
	-@erase "$(INTDIR)\TRACK.obj"
	-@erase "$(INTDIR)\TRACKWIN.obj"
	-@erase "$(INTDIR)\UTIL.obj"
	-@erase "$(INTDIR)\vc40.idb"
	-@erase "$(INTDIR)\vc40.pdb"
	-@erase "$(INTDIR)\WINPLAY.obj"
	-@erase "$(OUTDIR)\Jazz32.exe"
	-@erase "$(OUTDIR)\Jazz32.ilk"
	-@erase "$(OUTDIR)\Jazz32.pdb"

"$(OUTDIR)" :
    if not exist "$(OUTDIR)/$(NULL)" mkdir "$(OUTDIR)"

# ADD BASE CPP /nologo /W3 /Gm /GX /Zi /Od /D "WIN32" /D "_DEBUG" /D "_WINDOWS" /YX /c
# ADD CPP /nologo /W3 /Gm /GX /Zi /Od /I "d:\wx166\include\msw" /I "d:\wx166\include\base" /I "..\src" /I "..\mswin" /D "_DEBUG" /D "WIN32" /D "_WINDOWS" /D "wx_msw" /D WIN95=1 /D "MSVC" /YX"wx.h" /c
CPP_PROJ=/nologo /MLd /W3 /Gm /GX /Zi /Od /I "d:\wx166\include\msw" /I\
 "d:\wx166\include\base" /I "..\src" /I "..\mswin" /D "_DEBUG" /D "WIN32" /D\
 "_WINDOWS" /D "wx_msw" /D WIN95=1 /D "MSVC" /Fp"$(INTDIR)/Jazz32.pch" /YX"wx.h"\
 /Fo"$(INTDIR)/" /Fd"$(INTDIR)/" /c 
CPP_OBJS=.\Debug/
CPP_SBRS=.\.
# ADD BASE MTL /nologo /D "_DEBUG" /win32
# ADD MTL /nologo /D "_DEBUG" /win32
MTL_PROJ=/nologo /D "_DEBUG" /win32 
# ADD BASE RSC /l 0x407 /d "_DEBUG"
# ADD RSC /l 0x407 /i "d:\wx166\include\msw" /i "d:\wx166\contrib\fafa" /d "_DEBUG"
RSC_PROJ=/l 0x407 /fo"$(INTDIR)/Jazz.res" /i "d:\wx166\include\msw" /i\
 "d:\wx166\contrib\fafa" /d "_DEBUG" 
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
BSC32_FLAGS=/nologo /o"$(OUTDIR)/Jazz32.bsc" 
BSC32_SBRS= \
	
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:windows /debug /machine:I386
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib winmm.lib ctl3d32.lib comctl32.lib /nologo /subsystem:windows /debug /machine:I386
LINK32_FLAGS=kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib\
 advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib\
 odbccp32.lib winmm.lib ctl3d32.lib comctl32.lib /nologo /subsystem:windows\
 /incremental:yes /pdb:"$(OUTDIR)/Jazz32.pdb" /debug /machine:I386\
 /out:"$(OUTDIR)/Jazz32.exe" 
LINK32_OBJS= \
	"$(INTDIR)\ABOUT.obj" \
	"$(INTDIR)\COMMAND.obj" \
	"$(INTDIR)\CTRLEDIT.obj" \
	"$(INTDIR)\DIALOGS.obj" \
	"$(INTDIR)\DYNARRAY.obj" \
	"$(INTDIR)\EVENTS.obj" \
	"$(INTDIR)\EVENTWIN.obj" \
	"$(INTDIR)\FILTER.obj" \
	"$(INTDIR)\GS_DLG1.obj" \
	"$(INTDIR)\GS_DLG2.obj" \
	"$(INTDIR)\GUITAR.obj" \
	"$(INTDIR)\HARMONY.obj" \
	"$(INTDIR)\HARMONYP.obj" \
	"$(INTDIR)\HBANALYZ.obj" \
	"$(INTDIR)\JAZZ.obj" \
	"$(INTDIR)\Jazz.res" \
	"$(INTDIR)\JAZZDLL.obj" \
	"$(INTDIR)\MACTION.obj" \
	"$(INTDIR)\MSTDFILE.obj" \
	"$(INTDIR)\PIANOWIN.obj" \
	"$(INTDIR)\PLAYER.obj" \
	"$(INTDIR)\RANDOM.obj" \
	"$(INTDIR)\RHYTHM.obj" \
	"$(INTDIR)\SONG.obj" \
	"$(INTDIR)\TOOLBAR.obj" \
	"$(INTDIR)\TRACK.obj" \
	"$(INTDIR)\TRACKWIN.obj" \
	"$(INTDIR)\UTIL.obj" \
	"$(INTDIR)\WINPLAY.obj" \
	"..\..\Wx166\Lib\wx32.lib"

"$(OUTDIR)\Jazz32.exe" : "$(OUTDIR)" $(DEF_FILE) $(LINK32_OBJS)
    $(LINK32) @<<
  $(LINK32_FLAGS) $(LINK32_OBJS)
<<

!ENDIF 

.c{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.cpp{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.cxx{$(CPP_OBJS)}.obj:
   $(CPP) $(CPP_PROJ) $<  

.c{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

.cpp{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

.cxx{$(CPP_SBRS)}.sbr:
   $(CPP) $(CPP_PROJ) $<  

################################################################################
# Begin Target

# Name "jazz32 - Win32 Release"
# Name "jazz32 - Win32 Debug"

!IF  "$(CFG)" == "jazz32 - Win32 Release"

!ELSEIF  "$(CFG)" == "jazz32 - Win32 Debug"

!ENDIF 

################################################################################
# Begin Source File

SOURCE=\Jazz\Mswin\Jazz.rc
DEP_RSC_JAZZ_=\
	"..\..\wx166\include\msw\wx.rc"\
	

!IF  "$(CFG)" == "jazz32 - Win32 Release"


"$(INTDIR)\Jazz.res" : $(SOURCE) $(DEP_RSC_JAZZ_) "$(INTDIR)"
   $(RSC) /l 0x407 /fo"$(INTDIR)/Jazz.res" /i "d:\wx166\include\msw" /i\
 "d:\wx166\contrib\fafa" /i "\Jazz\Mswin" /d "NDEBUG" $(SOURCE)


!ELSEIF  "$(CFG)" == "jazz32 - Win32 Debug"


"$(INTDIR)\Jazz.res" : $(SOURCE) $(DEP_RSC_JAZZ_) "$(INTDIR)"
   $(RSC) /l 0x407 /fo"$(INTDIR)/Jazz.res" /i "d:\wx166\include\msw" /i\
 "d:\wx166\contrib\fafa" /i "\Jazz\Mswin" /d "_DEBUG" $(SOURCE)


!ENDIF 

# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Mswin\WINPLAY.cpp
DEP_CPP_WINPL=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Mswin\jazzdll.h"\
	"..\mswin\winplay.h"\
	"..\Src\config.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\midinet.h"\
	"..\src\player.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\src\trackwin.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	{$(INCLUDE)}"\sys\Types.h"\
	
NODEP_CPP_WINPL=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\WINPLAY.obj" : $(SOURCE) $(DEP_CPP_WINPL) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Mswin\JAZZDLL.cpp
DEP_CPP_JAZZD=\
	"..\Mswin\jazzdll.h"\
	

"$(INTDIR)\JAZZDLL.obj" : $(SOURCE) $(DEP_CPP_JAZZD) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\UTIL.cpp
DEP_CPP_UTIL_=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\events.h"\
	"..\src\jazz.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	
NODEP_CPP_UTIL_=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\UTIL.obj" : $(SOURCE) $(DEP_CPP_UTIL_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\COMMAND.cpp
DEP_CPP_COMMA=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\command.h"\
	"..\Src\events.h"\
	"..\Src\filter.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	
NODEP_CPP_COMMA=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\COMMAND.obj" : $(SOURCE) $(DEP_CPP_COMMA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\CTRLEDIT.cpp
DEP_CPP_CTRLE=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\ctrledit.h"\
	"..\Src\dynarray.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\Src\maction.h"\
	"..\Src\random.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	
NODEP_CPP_CTRLE=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\CTRLEDIT.obj" : $(SOURCE) $(DEP_CPP_CTRLE) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\DIALOGS.cpp
DEP_CPP_DIALO=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\command.h"\
	"..\Src\dialogs.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	
NODEP_CPP_DIALO=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\DIALOGS.obj" : $(SOURCE) $(DEP_CPP_DIALO) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\DYNARRAY.cpp
DEP_CPP_DYNAR=\
	"..\Src\dynarray.h"\
	

"$(INTDIR)\DYNARRAY.obj" : $(SOURCE) $(DEP_CPP_DYNAR) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\EVENTS.cpp
DEP_CPP_EVENT=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\events.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	
NODEP_CPP_EVENT=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\EVENTS.obj" : $(SOURCE) $(DEP_CPP_EVENT) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\EVENTWIN.cpp
DEP_CPP_EVENTW=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\dialogs.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\song.h"\
	"..\Src\toolbar.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	
NODEP_CPP_EVENTW=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\EVENTWIN.obj" : $(SOURCE) $(DEP_CPP_EVENTW) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\FILTER.cpp
DEP_CPP_FILTE=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\events.h"\
	"..\Src\filter.h"\
	"..\src\jazz.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	
NODEP_CPP_FILTE=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\FILTER.obj" : $(SOURCE) $(DEP_CPP_FILTE) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\GS_DLG1.cpp
DEP_CPP_GS_DL=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\config.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\Src\gs_dlgs.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\midinet.h"\
	"..\Src\mstdfile.h"\
	"..\src\player.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\src\trackwin.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	{$(INCLUDE)}"\sys\Types.h"\
	
NODEP_CPP_GS_DL=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\GS_DLG1.obj" : $(SOURCE) $(DEP_CPP_GS_DL) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\GS_DLG2.cpp
DEP_CPP_GS_DLG=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\config.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\Src\gs_dlgs.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\midinet.h"\
	"..\Src\mstdfile.h"\
	"..\src\player.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\src\trackwin.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	{$(INCLUDE)}"\sys\Types.h"\
	
NODEP_CPP_GS_DLG=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\GS_DLG2.obj" : $(SOURCE) $(DEP_CPP_GS_DLG) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\GUITAR.cpp
DEP_CPP_GUITA=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\config.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\Src\guitar.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\midinet.h"\
	"..\Src\pianowin.h"\
	"..\src\player.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	{$(INCLUDE)}"\sys\Types.h"\
	
NODEP_CPP_GUITA=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\GUITAR.obj" : $(SOURCE) $(DEP_CPP_GUITA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\HARMONY.cpp
DEP_CPP_HARMO=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\config.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\Src\guitar.h"\
	"..\Src\harmony.h"\
	"..\Src\harmonyp.h"\
	"..\Src\hbanalyz.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\midinet.h"\
	"..\Src\pianowin.h"\
	"..\src\player.h"\
	"..\Src\song.h"\
	"..\Src\toolbar.h"\
	"..\Src\track.h"\
	"..\src\trackwin.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	{$(INCLUDE)}"\sys\Types.h"\
	
NODEP_CPP_HARMO=\
	"..\..\wx166\include\base\gc_cpp.h"\
	"..\bitmaps\analyze.xpm"\
	"..\bitmaps\delchord.xpm"\
	"..\bitmaps\harscale.xpm"\
	"..\bitmaps\haunsch.xpm"\
	"..\bitmaps\ionscale.xpm"\
	"..\bitmaps\majscale.xpm"\
	"..\bitmaps\melscale.xpm"\
	"..\bitmaps\piano.xpm"\
	"..\bitmaps\same0.xpm"\
	"..\bitmaps\same1.xpm"\
	"..\bitmaps\same2.xpm"\
	"..\bitmaps\same3.xpm"\
	"..\bitmaps\same4.xpm"\
	"..\bitmaps\sameb.xpm"\
	"..\bitmaps\sameh.xpm"\
	"..\bitmaps\std251.xpm"\
	"..\bitmaps\transpose.xpm"\
	"..\bitmaps\tritone.xpm"\
	

"$(INTDIR)\HARMONY.obj" : $(SOURCE) $(DEP_CPP_HARMO) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\HARMONYP.cpp
DEP_CPP_HARMON=\
	"..\Src\harmonyp.h"\
	

"$(INTDIR)\HARMONYP.obj" : $(SOURCE) $(DEP_CPP_HARMON) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\HBANALYZ.cpp
DEP_CPP_HBANA=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\command.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\Src\harmonyp.h"\
	"..\Src\hbanalyz.h"\
	"..\Src\maction.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	
NODEP_CPP_HBANA=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\HBANALYZ.obj" : $(SOURCE) $(DEP_CPP_HBANA) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\JAZZ.cpp
DEP_CPP_JAZZ_C=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Mswin\jazzdll.h"\
	"..\mswin\winplay.h"\
	"..\Src\config.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\midinet.h"\
	"..\Src\mstdfile.h"\
	"..\src\player.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\src\trackwin.h"\
	"..\Src\util.h"\
	"..\Src\version.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	{$(INCLUDE)}"\sys\Types.h"\
	
NODEP_CPP_JAZZ_C=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\JAZZ.obj" : $(SOURCE) $(DEP_CPP_JAZZ_C) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\MACTION.cpp
DEP_CPP_MACTI=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\maction.h"\
	"..\Src\util.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	
NODEP_CPP_MACTI=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\MACTION.obj" : $(SOURCE) $(DEP_CPP_MACTI) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\MSTDFILE.cpp
DEP_CPP_MSTDF=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\events.h"\
	"..\Src\mstdfile.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	
NODEP_CPP_MSTDF=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\MSTDFILE.obj" : $(SOURCE) $(DEP_CPP_MSTDF) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\PIANOWIN.cpp
DEP_CPP_PIANO=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\command.h"\
	"..\Src\config.h"\
	"..\Src\ctrledit.h"\
	"..\Src\dialogs.h"\
	"..\Src\dynarray.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\Src\guitar.h"\
	"..\Src\harmony.h"\
	"..\Src\harmonyp.h"\
	"..\Src\hbanalyz.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\midinet.h"\
	"..\Src\mstdfile.h"\
	"..\Src\pianowin.h"\
	"..\src\player.h"\
	"..\Src\random.h"\
	"..\Src\song.h"\
	"..\Src\toolbar.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	{$(INCLUDE)}"\sys\Types.h"\
	
NODEP_CPP_PIANO=\
	"..\..\wx166\include\base\gc_cpp.h"\
	"..\bitmaps\cut.xpm"\
	"..\bitmaps\delete.xpm"\
	"..\bitmaps\evnts.xpm"\
	"..\bitmaps\help.xpm"\
	"..\bitmaps\note16.xpm"\
	"..\bitmaps\note163.xpm"\
	"..\bitmaps\note8.xpm"\
	"..\bitmaps\note83.xpm"\
	"..\bitmaps\panic.xpm"\
	"..\bitmaps\quantize.xpm"\
	"..\bitmaps\shiftl.xpm"\
	"..\bitmaps\shiftr.xpm"\
	"..\bitmaps\undo.xpm"\
	

"$(INTDIR)\PIANOWIN.obj" : $(SOURCE) $(DEP_CPP_PIANO) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\PLAYER.cpp
DEP_CPP_PLAYE=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\config.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\midinet.h"\
	"..\src\player.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\src\trackwin.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	{$(INCLUDE)}"\sys\Types.h"\
	
NODEP_CPP_PLAYE=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\PLAYER.obj" : $(SOURCE) $(DEP_CPP_PLAYE) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\RANDOM.cpp
DEP_CPP_RANDO=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\dynarray.h"\
	"..\Src\random.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	
NODEP_CPP_RANDO=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\RANDOM.obj" : $(SOURCE) $(DEP_CPP_RANDO) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\RHYTHM.cpp
DEP_CPP_RHYTH=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\command.h"\
	"..\Src\dynarray.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\Src\harmony.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\pianowin.h"\
	"..\Src\random.h"\
	"..\Src\rhythm.h"\
	"..\Src\song.h"\
	"..\Src\toolbar.h"\
	"..\Src\track.h"\
	"..\src\trackwin.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	
NODEP_CPP_RHYTH=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\RHYTHM.obj" : $(SOURCE) $(DEP_CPP_RHYTH) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\SONG.cpp
DEP_CPP_SONG_=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\command.h"\
	"..\Src\events.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	
NODEP_CPP_SONG_=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\SONG.obj" : $(SOURCE) $(DEP_CPP_SONG_) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\TOOLBAR.cpp
DEP_CPP_TOOLB=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\toolbar.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	
NODEP_CPP_TOOLB=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\TOOLBAR.obj" : $(SOURCE) $(DEP_CPP_TOOLB) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\TRACK.cpp
DEP_CPP_TRACK=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Src\config.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\midinet.h"\
	"..\src\player.h"\
	"..\Src\song.h"\
	"..\Src\track.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	{$(INCLUDE)}"\sys\Types.h"\
	
NODEP_CPP_TRACK=\
	"..\..\wx166\include\base\gc_cpp.h"\
	

"$(INTDIR)\TRACK.obj" : $(SOURCE) $(DEP_CPP_TRACK) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\TRACKWIN.cpp
DEP_CPP_TRACKW=\
	"..\..\Wx166\Include\Base\Wx_dcps.h"\
	"..\..\Wx166\Include\Base\Wx_hash.h"\
	"..\..\Wx166\Include\Base\Wx_lay.h"\
	"..\..\Wx166\Include\Base\Wx_list.h"\
	"..\..\Wx166\Include\Base\Wx_mem.h"\
	"..\..\Wx166\Include\Base\Wx_res.h"\
	"..\..\Wx166\Include\Base\Wx_sysev.h"\
	"..\..\Wx166\Include\Base\Wx_tbar.h"\
	"..\..\Wx166\Include\Base\Wx_types.h"\
	"..\..\Wx166\Include\Base\Wx_utils.h"\
	"..\..\Wx166\Include\Base\Wx_ver.h"\
	"..\Mswin\jazzdll.h"\
	"..\mswin\winplay.h"\
	"..\Src\command.h"\
	"..\Src\config.h"\
	"..\Src\dialogs.h"\
	"..\Src\dynarray.h"\
	"..\Src\events.h"\
	"..\Src\eventwin.h"\
	"..\Src\filter.h"\
	"..\Src\gs_dlgs.h"\
	"..\Src\harmony.h"\
	"..\src\jazz.h"\
	"..\Src\maction.h"\
	"..\Src\midinet.h"\
	"..\Src\mstdfile.h"\
	"..\Src\pianowin.h"\
	"..\src\player.h"\
	"..\Src\random.h"\
	"..\Src\rhythm.h"\
	"..\Src\song.h"\
	"..\Src\toolbar.h"\
	"..\Src\track.h"\
	"..\src\trackwin.h"\
	"..\Src\util.h"\
	"\wx166\include\base\common.h"\
	"\wx166\include\base\wb_buttn.h"\
	"\wx166\include\base\wb_canvs.h"\
	"\wx166\include\base\wb_check.h"\
	"\wx166\include\base\wb_choic.h"\
	"\wx166\include\base\wb_cmdlg.h"\
	"\wx166\include\base\wb_combo.h"\
	"\wx166\include\base\wb_dc.h"\
	"\wx166\include\base\wb_dccan.h"\
	"\wx166\include\base\wb_dcmem.h"\
	"\wx166\include\base\wb_dcpan.h"\
	"\wx166\include\base\wb_dialg.h"\
	"\wx166\include\base\wb_frame.h"\
	"\wx166\include\base\wb_gauge.h"\
	"\wx166\include\base\wb_gdi.h"\
	"\wx166\include\base\wb_group.h"\
	"\wx166\include\base\wb_ipc.h"\
	"\wx166\include\base\wb_ipcob.h"\
	"\wx166\include\base\wb_item.h"\
	"\wx166\include\base\wb_lbox.h"\
	"\wx166\include\base\wb_main.h"\
	"\wx166\include\base\wb_menu.h"\
	"\wx166\include\base\wb_messg.h"\
	"\wx166\include\base\wb_mnuit.h"\
	"\wx166\include\base\wb_mtxt.h"\
	"\wx166\include\base\wb_panel.h"\
	"\wx166\include\base\wb_rbox.h"\
	"\wx166\include\base\wb_slidr.h"\
	"\wx166\include\base\wb_text.h"\
	"\wx166\include\base\wb_timer.h"\
	"\wx166\include\base\wb_txt.h"\
	"\wx166\include\base\wb_win.h"\
	"\wx166\include\base\wx.h"\
	"\wx166\include\base\wx_bbar.h"\
	"\wx166\include\base\wx_defs.h"\
	"\wx166\include\base\wx_form.h"\
	"\wx166\include\base\wx_help.h"\
	"\wx166\include\base\wx_mgstr.h"\
	"\wx166\include\base\wx_obj.h"\
	"\wx166\include\base\wx_setup.h"\
	"\wx166\include\base\wx_stdev.h"\
	"\wx166\include\msw\wx_buttn.h"\
	"\wx166\include\msw\wx_canvs.h"\
	"\wx166\include\msw\wx_check.h"\
	"\wx166\include\msw\wx_choic.h"\
	"\wx166\include\msw\wx_cmdlg.h"\
	"\wx166\include\msw\wx_combo.h"\
	"\wx166\include\msw\wx_dc.h"\
	"\wx166\include\msw\wx_dccan.h"\
	"\wx166\include\msw\wx_dcmem.h"\
	"\wx166\include\msw\wx_dcpan.h"\
	"\wx166\include\msw\wx_dialg.h"\
	"\wx166\include\msw\wx_frame.h"\
	"\wx166\include\msw\wx_gauge.h"\
	"\wx166\include\msw\wx_gdi.h"\
	"\wx166\include\msw\wx_group.h"\
	"\wx166\include\msw\wx_ipc.h"\
	"\wx166\include\msw\wx_ipcob.h"\
	"\wx166\include\msw\wx_item.h"\
	"\wx166\include\msw\wx_lbox.h"\
	"\wx166\include\msw\wx_main.h"\
	"\wx166\include\msw\wx_menu.h"\
	"\wx166\include\msw\wx_messg.h"\
	"\wx166\include\msw\wx_mnuit.h"\
	"\wx166\include\msw\wx_mtxt.h"\
	"\wx166\include\msw\wx_panel.h"\
	"\wx166\include\msw\wx_rbox.h"\
	"\wx166\include\msw\wx_slidr.h"\
	"\wx166\include\msw\wx_text.h"\
	"\wx166\include\msw\wx_timer.h"\
	"\wx166\include\msw\wx_txt.h"\
	"\wx166\include\msw\wx_win.h"\
	{$(INCLUDE)}"\sys\Timeb.h"\
	{$(INCLUDE)}"\sys\Types.h"\
	
NODEP_CPP_TRACKW=\
	"..\..\wx166\include\base\gc_cpp.h"\
	"..\bitmaps\delete.xpm"\
	"..\bitmaps\help.xpm"\
	"..\bitmaps\mixer.xpm"\
	"..\bitmaps\new.xpm"\
	"..\bitmaps\open.xpm"\
	"..\bitmaps\panic.xpm"\
	"..\bitmaps\quantize.xpm"\
	"..\bitmaps\repl.xpm"\
	"..\bitmaps\save.xpm"\
	"..\bitmaps\undo.xpm"\
	

"$(INTDIR)\TRACKWIN.obj" : $(SOURCE) $(DEP_CPP_TRACKW) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Jazz\Src\ABOUT.cpp
DEP_CPP_ABOUT=\
	"..\Src\version.h"\
	

"$(INTDIR)\ABOUT.obj" : $(SOURCE) $(DEP_CPP_ABOUT) "$(INTDIR)"
   $(CPP) $(CPP_PROJ) $(SOURCE)


# End Source File
################################################################################
# Begin Source File

SOURCE=\Wx166\Lib\wx32.lib

!IF  "$(CFG)" == "jazz32 - Win32 Release"

!ELSEIF  "$(CFG)" == "jazz32 - Win32 Debug"

!ENDIF 

# End Source File
# End Target
# End Project
################################################################################
