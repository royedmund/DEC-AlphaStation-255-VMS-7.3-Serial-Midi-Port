# Microsoft Visual C++ generated build script - Do not modify

PROJ = JAZZ
DEBUG = 0
PROGTYPE = 0
CALLER = 
ARGS = 
DLLS = 
D_RCDEFINES = /d_DEBUG 
R_RCDEFINES = /dNDEBUG 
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
FIRSTCPP = ABOUT.CXX   
RC = rc
CFLAGS_D_WEXE = /G2 /W3 /Zi /AL /YX /Od /D "_DEBUG" /D "wx_msw" /I "d:\wxwin\include\msw" /I "d:\wxwin\include\base" /FR /GA /Fd"JAZZ.PDB" /Fp"JAZZ.PCH"
CFLAGS_R_WEXE = /G3 /W2 /AL /YX /O2 /D "NDEBUG" /D "wx_msw" /I "d:\wxwin\include\msw" /I "d:\wxwin\include\base" /I "..\src" /I "..\mswin" /FR /GA /Fp"JAZZ.PCH"
LFLAGS_D_WEXE = /NOD /PACKC:61440 /SEG:2048 /ALIGN:16 /ONERROR:NOEXE /CO  
LFLAGS_R_WEXE = /NOD /PACKC:61440 /SEG:2048 /ALIGN:16 /ONERROR:NOEXE  
LIBS_D_WEXE = oldnames libw llibcew commdlg.lib ddeml.lib mmsystem.lib shell.lib 
LIBS_R_WEXE = oldnames libw llibcew commdlg.lib ddeml.lib mmsystem.lib shell.lib 
RCFLAGS = /nologo /i\wxwin\contrib\fafa 
RESFLAGS = /nologo /k 
RUNFLAGS = 
DEFFILE = JAZZ.DEF
OBJS_EXT = ..\..\WXWIN\SRC\MSW\DUMMY.OBJ 
LIBS_EXT = ..\..\WXWIN\LIB\WX.LIB ..\..\WXWIN\CONTRIB\CTL3D\CTL3DV2.LIB JAZZDLL.LIB 
!if "$(DEBUG)" == "1"
CFLAGS = $(CFLAGS_D_WEXE)
LFLAGS = $(LFLAGS_D_WEXE)
LIBS = $(LIBS_D_WEXE)
MAPFILE = nul
RCDEFINES = $(D_RCDEFINES)
!else
CFLAGS = $(CFLAGS_R_WEXE)
LFLAGS = $(LFLAGS_R_WEXE)
LIBS = $(LIBS_R_WEXE)
MAPFILE = nul
RCDEFINES = $(R_RCDEFINES)
!endif
!if [if exist MSVC.BND del MSVC.BND]
!endif
SBRS = WINPLAY.SBR \
		ABOUT.SBR \
		COMMAND.SBR \
		DIALOGS.SBR \
		DYNARRAY.SBR \
		EVENTS.SBR \
		EVENTWIN.SBR \
		FILTER.SBR \
		GS_DLG1.SBR \
		GS_DLG2.SBR \
		HARMONY.SBR \
		JAZZ.SBR \
		MACTION.SBR \
		MSTDFILE.SBR \
		PIANOWIN.SBR \
		PLAYER.SBR \
		RANDOM.SBR \
		RHYTHM.SBR \
		SONG.SBR \
		TRACK.SBR \
		TRACKWIN.SBR \
		UTIL.SBR \
		CTRLEDIT.SBR \
		GUITAR.SBR \
		HARMONYP.SBR


DUMMY_DEP = 

WX_DEP = 

CTL3DV2_DEP = 

JAZZDLL_DEP = 

WINPLAY_DEP = d:\jazz\mswin\winplay.h \
	d:\jazz\mswin\jazzdll.h


ABOUT_DEP = d:\jazz\src\version.h


COMMAND_DEP = d:\jazz\src\command.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\events.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\filter.h


DIALOGS_DEP = d:\jazz\src\dialogs.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\events.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\command.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h


DYNARRAY_DEP = d:\jazz\src\dynarray.h


EVENTS_DEP = d:\jazz\src\events.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h


EVENTWIN_DEP = d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\events.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\dialogs.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h


FILTER_DEP = d:\jazz\src\filter.h \
	d:\jazz\src\util.h \
	d:\jazz\src\events.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h


GS_DLG1_DEP = d:\jazz\src\gs_dlgs.h \
	d:\jazz\src\trackwin.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\events.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\mstdfile.h \
	d:\jazz\src\player.h \
	d:\jazz\src\config.h \
	d:\jazz\src\midinet.h \
	sys/soundcar.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h


GS_DLG2_DEP = d:\jazz\src\gs_dlgs.h \
	d:\jazz\src\trackwin.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\events.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\mstdfile.h \
	d:\jazz\src\player.h \
	d:\jazz\src\config.h \
	d:\jazz\src\midinet.h \
	sys/soundcar.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h


HARMONY_DEP = d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\harmony.h \
	d:\jazz\src\harmonyp.h \
	d:\jazz\src\player.h \
	d:\jazz\src\config.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\events.h \
	d:\jazz\src\track.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\song.h \
	d:\jazz\src\midinet.h \
	sys/soundcar.h \
	d:\jazz\src\trackwin.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\pianowin.h \
	d:\jazz\src\guitar.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h


JAZZ_DEP = d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\config.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\events.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\trackwin.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\mstdfile.h \
	d:\jazz\src\player.h \
	d:\jazz\src\midinet.h \
	sys/soundcar.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h \
	d:\jazz\src\version.h


MACTION_DEP = d:\jazz\src\maction.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h


MSTDFILE_DEP = d:\jazz\src\mstdfile.h \
	d:\jazz\src\events.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h


PIANOWIN_DEP = d:\jazz\src\pianowin.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\events.h \
	d:\jazz\src\track.h \
	d:\jazz\src\song.h \
	d:\jazz\src\mstdfile.h \
	d:\jazz\src\dialogs.h \
	d:\jazz\src\command.h \
	d:\jazz\src\player.h \
	d:\jazz\src\config.h \
	d:\jazz\src\midinet.h \
	sys/soundcar.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h \
	d:\jazz\src\ctrledit.h \
	d:\jazz\src\random.h \
	d:\jazz\src\dynarray.h \
	d:\jazz\src\guitar.h \
	d:\jazz\src\harmony.h \
	d:\jazz\src\harmonyp.h


PLAYER_DEP = d:\jazz\src\player.h \
	d:\jazz\src\config.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\events.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\track.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\song.h \
	d:\jazz\src\midinet.h \
	sys/soundcar.h \
	d:\jazz\src\trackwin.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h


RANDOM_DEP = d:\jazz\src\random.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\dynarray.h


RHYTHM_DEP = d:\jazz\src\rhythm.h \
	d:\jazz\src\random.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\dynarray.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\events.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h \
	d:\jazz\src\command.h \
	d:\jazz\src\harmony.h \
	d:\jazz\src\trackwin.h \
	d:\jazz\src\pianowin.h


SONG_DEP = d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\events.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\command.h


TRACK_DEP = d:\jazz\src\track.h \
	d:\jazz\src\events.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\player.h \
	d:\jazz\src\config.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\song.h \
	d:\jazz\src\midinet.h \
	sys/soundcar.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\jazz\src\filter.h


TRACKWIN_DEP = d:\jazz\src\trackwin.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\events.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\mstdfile.h \
	d:\jazz\src\pianowin.h \
	d:\jazz\src\command.h \
	d:\jazz\src\dialogs.h \
	d:\jazz\src\player.h \
	d:\jazz\src\config.h \
	d:\jazz\src\midinet.h \
	sys/soundcar.h \
	d:\jazz\src\harmony.h \
	d:\jazz\src\rhythm.h \
	d:\jazz\src\random.h \
	d:\jazz\src\dynarray.h \
	d:\jazz\src\gs_dlgs.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h 


UTIL_DEP = d:\jazz\src\util.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_form.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h \
	d:\jazz\src\events.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h


CTRLEDIT_DEP = d:\jazz\src\ctrledit.h \
	d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\random.h \
	d:\jazz\src\dynarray.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\events.h \
	d:\jazz\src\song.h \
	d:\jazz\src\track.h


GUITAR_DEP = d:\wxwin\include\base\wx.h \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\base\common.h \
	d:\wxwin\include\base\wx_ver.h \
	d:\wxwin\include\base\wx_mem.h \
	d:\wxwin\include\msw\wx_win.h \
	d:\wxwin\include\base\wb_win.h \
	d:\wxwin\include\base\wx_obj.h \
	d:\wxwin\include\base\wx_stdev.h \
	d:\wxwin\include\base\wx_sysev.h \
	d:\wxwin\include\base\wx_types.h \
	d:\wxwin\include\base\wx_hash.h \
	d:\wxwin\include\base\wx_list.h \
	d:\wxwin\include\msw\wx_frame.h \
	d:\wxwin\include\base\wb_frame.h \
	d:\wxwin\include\msw\wx_dc.h \
	d:\wxwin\include\msw\wx_gdi.h \
	d:\wxwin\include\base\wb_gdi.h \
	d:\wxwin\include\base\wb_dc.h \
	d:\wxwin\include\msw\wx_dccan.h \
	d:\wxwin\include\base\wb_dccan.h \
	d:\wxwin\include\msw\wx_dcmem.h \
	d:\wxwin\include\base\wb_dcmem.h \
	d:\wxwin\include\base\wx_dcps.h \
	d:\wxwin\include\msw\wx_canvs.h \
	d:\wxwin\include\base\wb_canvs.h \
	d:\wxwin\include\msw\wx_panel.h \
	d:\wxwin\include\base\wb_panel.h \
	d:\wxwin\include\msw\wx_dcpan.h \
	d:\wxwin\include\base\wb_dcpan.h \
	d:\wxwin\include\msw\wx_buttn.h \
	d:\wxwin\include\base\wb_buttn.h \
	d:\wxwin\include\msw\wx_item.h \
	d:\wxwin\include\base\wb_item.h \
	d:\wxwin\include\msw\wx_check.h \
	d:\wxwin\include\base\wb_check.h \
	d:\wxwin\include\msw\wx_choic.h \
	d:\wxwin\include\base\wb_choic.h \
	d:\wxwin\include\msw\wx_messg.h \
	d:\wxwin\include\base\wb_messg.h \
	d:\wxwin\include\msw\wx_lbox.h \
	d:\wxwin\include\base\wb_lbox.h \
	d:\wxwin\include\msw\wx_rbox.h \
	d:\wxwin\include\base\wb_rbox.h \
	d:\wxwin\include\msw\wx_txt.h \
	d:\wxwin\include\base\wb_txt.h \
	d:\wxwin\include\msw\wx_mtxt.h \
	d:\wxwin\include\base\wb_mtxt.h \
	d:\wxwin\include\msw\wx_slidr.h \
	d:\wxwin\include\base\wb_slidr.h \
	d:\wxwin\include\msw\wx_group.h \
	d:\wxwin\include\base\wb_group.h \
	d:\wxwin\include\msw\wx_gauge.h \
	d:\wxwin\include\base\wb_gauge.h \
	d:\wxwin\include\msw\wx_menu.h \
	d:\wxwin\include\base\wb_menu.h \
	d:\wxwin\include\msw\wx_mnuit.h \
	d:\wxwin\include\base\wb_mnuit.h \
	d:\wxwin\include\msw\wx_text.h \
	d:\wxwin\include\base\wb_text.h \
	d:\wxwin\include\msw\wx_main.h \
	d:\wxwin\include\base\wx_mgstr.h \
	d:\wxwin\include\base\wb_main.h \
	d:\wxwin\include\msw\wx_dialg.h \
	d:\wxwin\include\base\wb_dialg.h \
	d:\wxwin\include\base\wx_utils.h \
	x11/xlib.h \
	d:\wxwin\include\msw\wx_cmdlg.h \
	d:\wxwin\include\base\wb_cmdlg.h \
	d:\wxwin\include\base\wx_res.h \
	d:\wxwin\include\base\wx_lay.h \
	d:\jazz\src\guitar.h \
	d:\jazz\src\pianowin.h \
	d:\jazz\src\eventwin.h \
	d:\wxwin\include\base\wx_bbar.h \
	d:\wxwin\include\base\wx_tbar.h \
	d:\jazz\src\maction.h \
	d:\wxwin\include\msw\wx_timer.h \
	d:\wxwin\include\base\wb_timer.h \
	d:\jazz\src\util.h \
	d:\wxwin\include\base\wx_form.h \
	d:\jazz\src\filter.h \
	d:\jazz\src\events.h \
	d:\jazz\src\track.h \
	d:\jazz\src\song.h \
	d:\jazz\src\player.h \
	d:\jazz\src\config.h \
	d:\jazz\src\midinet.h \
	sys/soundcar.h \
	d:\jazz\src\jazz.h \
	d:\wxwin\include\base\wx_help.h \
	d:\wxwin\include\msw\wx_ipc.h \
	d:\wxwin\include\base\wb_ipc.h \
	d:\wxwin\include\msw\wx_ipcob.h \
	d:\wxwin\include\base\wb_ipcob.h


HARMONYP_DEP = d:\jazz\src\harmonyp.h


JAZZ_RCDEP = d:\wxwin\include\msw\wx.rc \
	d:\wxwin\include\base\wx_setup.h \
	d:\wxwin\include\msw\hand.cur \
	d:\wxwin\include\msw\bullseye.cur \
	d:\wxwin\include\msw\pencil.cur \
	d:\wxwin\include\msw\magnif1.cur \
	d:\wxwin\include\msw\noentry.cur \
	d:\wxwin\include\msw\size.cur \
	d:\wxwin\include\msw\roller.cur \
	d:\wxwin\include\msw\watch1.cur \
	d:\wxwin\include\msw\pbrush.cur \
	d:\wxwin\include\msw\pntleft.cur \
	d:\wxwin\include\msw\pntright.cur \
	d:\wxwin\include\msw\query.cur \
	d:\wxwin\include\msw\blank.cur \
	d:\wxwin\include\msw\std.ico \
	d:\wxwin\include\msw\mdi.ico \
	d:\wxwin\include\msw\child.ico \
	d:\jazz\bitmaps\open.bmp \
	d:\jazz\bitmaps\save.bmp \
	d:\jazz\bitmaps\new.bmp \
	d:\jazz\bitmaps\repl.bmp \
	d:\jazz\bitmaps\delete.bmp \
	d:\jazz\bitmaps\cut.bmp \
	d:\jazz\bitmaps\quantize.bmp \
	d:\jazz\bitmaps\mixer.bmp \
	d:\jazz\bitmaps\undo.bmp \
	d:\jazz\bitmaps\evnts.bmp \
	d:\jazz\bitmaps\panic.bmp \
	d:\jazz\bitmaps\help.bmp \
	d:\jazz\bitmaps\note8.bmp \
	d:\jazz\bitmaps\note83.bmp \
	d:\jazz\bitmaps\note16.bmp \
	d:\jazz\bitmaps\note163.bmp


all:	$(PROJ).EXE $(PROJ).BSC

WINPLAY.OBJ:	WINPLAY.CXX $(WINPLAY_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c WINPLAY.CXX

ABOUT.OBJ:	..\SRC\ABOUT.CXX $(ABOUT_DEP)
	$(CPP) $(CFLAGS) $(CPPCREATEPCHFLAG) /c ..\SRC\ABOUT.CXX

COMMAND.OBJ:	..\SRC\COMMAND.CXX $(COMMAND_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\COMMAND.CXX

DIALOGS.OBJ:	..\SRC\DIALOGS.CXX $(DIALOGS_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\DIALOGS.CXX

DYNARRAY.OBJ:	..\SRC\DYNARRAY.CXX $(DYNARRAY_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\DYNARRAY.CXX

EVENTS.OBJ:	..\SRC\EVENTS.CXX $(EVENTS_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\EVENTS.CXX

EVENTWIN.OBJ:	..\SRC\EVENTWIN.CXX $(EVENTWIN_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\EVENTWIN.CXX

FILTER.OBJ:	..\SRC\FILTER.CXX $(FILTER_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\FILTER.CXX

GS_DLG1.OBJ:	..\SRC\GS_DLG1.CXX $(GS_DLG1_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\GS_DLG1.CXX

GS_DLG2.OBJ:	..\SRC\GS_DLG2.CXX $(GS_DLG2_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\GS_DLG2.CXX

HARMONY.OBJ:	..\SRC\HARMONY.CXX $(HARMONY_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\HARMONY.CXX

JAZZ.OBJ:	..\SRC\JAZZ.CXX $(JAZZ_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\JAZZ.CXX

MACTION.OBJ:	..\SRC\MACTION.CXX $(MACTION_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\MACTION.CXX

MSTDFILE.OBJ:	..\SRC\MSTDFILE.CXX $(MSTDFILE_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\MSTDFILE.CXX

PIANOWIN.OBJ:	..\SRC\PIANOWIN.CXX $(PIANOWIN_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\PIANOWIN.CXX

PLAYER.OBJ:	..\SRC\PLAYER.CXX $(PLAYER_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\PLAYER.CXX

RANDOM.OBJ:	..\SRC\RANDOM.CXX $(RANDOM_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\RANDOM.CXX

RHYTHM.OBJ:	..\SRC\RHYTHM.CXX $(RHYTHM_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\RHYTHM.CXX

SONG.OBJ:	..\SRC\SONG.CXX $(SONG_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\SONG.CXX

TRACK.OBJ:	..\SRC\TRACK.CXX $(TRACK_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\TRACK.CXX

TRACKWIN.OBJ:	..\SRC\TRACKWIN.CXX $(TRACKWIN_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\TRACKWIN.CXX

UTIL.OBJ:	..\SRC\UTIL.CXX $(UTIL_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\UTIL.CXX

CTRLEDIT.OBJ:	..\SRC\CTRLEDIT.CXX $(CTRLEDIT_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\CTRLEDIT.CXX

GUITAR.OBJ:	..\SRC\GUITAR.CXX $(GUITAR_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\GUITAR.CXX

HARMONYP.OBJ:	..\SRC\HARMONYP.CXX $(HARMONYP_DEP)
	$(CPP) $(CFLAGS) $(CPPUSEPCHFLAG) /c ..\SRC\HARMONYP.CXX

JAZZ.RES:	JAZZ.RC $(JAZZ_RCDEP)
	$(RC) $(RCFLAGS) $(RCDEFINES) -r JAZZ.RC


$(PROJ).EXE::	JAZZ.RES

$(PROJ).EXE::	WINPLAY.OBJ ABOUT.OBJ COMMAND.OBJ DIALOGS.OBJ DYNARRAY.OBJ EVENTS.OBJ \
	EVENTWIN.OBJ FILTER.OBJ GS_DLG1.OBJ GS_DLG2.OBJ HARMONY.OBJ JAZZ.OBJ MACTION.OBJ \
	MSTDFILE.OBJ PIANOWIN.OBJ PLAYER.OBJ RANDOM.OBJ RHYTHM.OBJ SONG.OBJ TRACK.OBJ TRACKWIN.OBJ \
	UTIL.OBJ CTRLEDIT.OBJ GUITAR.OBJ HARMONYP.OBJ $(OBJS_EXT) $(DEFFILE)
	echo >NUL @<<$(PROJ).CRF
WINPLAY.OBJ +
ABOUT.OBJ +
COMMAND.OBJ +
DIALOGS.OBJ +
DYNARRAY.OBJ +
EVENTS.OBJ +
EVENTWIN.OBJ +
FILTER.OBJ +
GS_DLG1.OBJ +
GS_DLG2.OBJ +
HARMONY.OBJ +
JAZZ.OBJ +
MACTION.OBJ +
MSTDFILE.OBJ +
PIANOWIN.OBJ +
PLAYER.OBJ +
RANDOM.OBJ +
RHYTHM.OBJ +
SONG.OBJ +
TRACK.OBJ +
TRACKWIN.OBJ +
UTIL.OBJ +
CTRLEDIT.OBJ +
GUITAR.OBJ +
HARMONYP.OBJ +
$(OBJS_EXT)
$(PROJ).EXE
$(MAPFILE)
d:\msvc\lib\+
d:\msvc\mfc\lib\+
..\..\WXWIN\LIB\WX.LIB+
..\..\WXWIN\CONTRIB\CTL3D\CTL3DV2.LIB+
JAZZDLL.LIB+
$(LIBS)
$(DEFFILE);
<<
	link $(LFLAGS) @$(PROJ).CRF
	$(RC) $(RESFLAGS) JAZZ.RES $@
	@copy $(PROJ).CRF MSVC.BND

$(PROJ).EXE::	JAZZ.RES
	if not exist MSVC.BND 	$(RC) $(RESFLAGS) JAZZ.RES $@

run: $(PROJ).EXE
	$(PROJ) $(RUNFLAGS)


$(PROJ).BSC: $(SBRS)
	bscmake @<<
/o$@ $(SBRS)
<<
