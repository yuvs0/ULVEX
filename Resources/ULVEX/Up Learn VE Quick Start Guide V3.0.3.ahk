;	UP LEARN VIDEO EDITING ACCELERATOR (ULVEX)
;	ACCELERATOR
;	VERSION 3.0.3

;	Init Tags
	#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
;	#Warn  ; Enable warnings to assist with detecting common errors.
	SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
	SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
	#SingleInstance force
	#MaxThreadsPerHotkey 4
	SetWinDelay, -1
	global Scale = % Round(A_ScreenDPI/96, 2)
	#Include %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\CustomFont.ahk
	SetTitleMatchMode, 2
	
{ ; Fonts
	MontserratBold := New CustomFont(A_AppData "\Up Learn\VE Tools\ULVEX\Resources\Fonts\Montserrat-Bold.ttf")
	MontserratSemibold := New CustomFont(A_AppData "\Up Learn\VE Tools\ULVEX\Resources\Fonts\Montserrat-SemiBold.ttf")
	MontserratMedium := New CustomFont(A_AppData "\Up Learn\VE Tools\ULVEX\Resources\Fonts\Montserrat-Medium.ttf")
	MontserratRegular := New CustomFont(A_AppData "\Up Learn\VE Tools\ULVEX\Resources\Fonts\Montserrat-Regular.ttf")
	MontserratLight := New CustomFont(A_AppData "\Up Learn\VE Tools\ULVEX\Resources\Fonts\Montserrat-Light.ttf")
		if (substr(a_osversion, 1, 2) != 10) {
			SegoeMDL2Assets := New CustomFont(A_AppData "\Up Learn\VE Tools\ULVEX\Resources\Fonts\segmdl2.ttf")
		}
}


;	Config/Init
	global currentVer := "3.0.3"
	IconFile := A_AppData "\Up Learn\VE Tools\ULVEX\Resources\ULVEX2.ico"

Gui, ULVEX:New, -Caption -Border +HwndULVEXGui, "Up Learn VE Quick Start Guide"
Gui, ULVEX:Color, 0xFFFFFF
Gui, Add, Picture, w1000 h500 x0 y0, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\VEQSG\Back\%Scale%x\Main.png
Gui, Add, Picture, w1 h32 x960 y0 gCloseApp vcloseBackG, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\Solids\Red.bmp
GuiControl, Move, closeBackG, w-2
Gui, Font, s12, Segoe MDL2 Assets
Gui, Add, Text, x972 y8 c0x000000 gCloseApp vcloseButton BackgroundTrans, % Chr(0xE711)
Gui, Font, s24 c0x009245, Segoe MDL2 Assets
Gui, Add, Text, x320 y160 BackgroundTrans, % Chr(0xE72D)
Gui, Add, Text, x320 y250 BackgroundTrans, % Chr(0xE8A1)
Gui, Add, Text, x320 y340 BackgroundTrans, % Chr(0xE8E5)
Gui, Add, Text, x320 y430 BackgroundTrans, % Chr(0xED0E)
Gui, Add, Text, x320 y520 BackgroundTrans, % Chr(0xE7C8)
Gui, Font, s16, Segoe MDL2 Assets
Gui, Add, Text, x324 y612 c0x0081DA gProcDoc BackgroundTrans, % Chr(0xEADF)
Gui, Add, Text, x325 y652 c0x000000 gHotkeys BackgroundTrans, % Chr(0xEDA7)
Gui, Font, s14 c0x009245, Montserrat SemiBold
Gui, Add, Text, x320 y57 w300 h29 BackgroundTrans, Up Learn VE Quick Start Guide
Gui, Font, s32 c0x151515, Montserrat Light
Gui, Add, Text, x320 y80 w420 h66 BackgroundTrans, What's New
Gui, Font, s16 c0x009245, Montserrat Regular
Gui, Add, Text, x363 y160 w576 BackgroundTrans, New PowerPoint Export macro
Gui, Add, Text, x363 y250 w576 BackgroundTrans, VE Accelerator Dashboard
Gui, Add, Text, x363 y340 w576 BackgroundTrans, New One-Click Installer
Gui, Add, Text, x363 y430 w576 BackgroundTrans, New Premiere Pro Template
Gui, Add, Text, x363 y520 w576 BackgroundTrans, Automatic Recording Initiation and Clicking Engine
Gui, Font, s12 c0x000000, Montserrat Medium
Gui, Add, Text, x363 y188 w576 BackgroundTrans, Export your PowerPoint as a 720p MP4 with the correct filename all with a single button press!
Gui, Add, Text, x363 y278 w576 BackgroundTrans, See visual feedback and keep track of what Up Learn VE Accelerator is doing in the background!
Gui, Add, Text, x363 y368 w576 BackgroundTrans, A shiny, super-easy installation tool for the easiest setup experience of VE Accelerator and VE Tools yet!
Gui, Add, Text, x363 y458 w576 BackgroundTrans, Get up and running on new projects faster than ever with template files created at the press of a button!
Gui, Add, Text, x363 y548 w576 BackgroundTrans, Timing at the start of presentations are now uniform and controlled by VE Accelerator thanks to automatic recording initiation.
Gui, Font, s12, Montserrat SemiBold
Gui, Add, Text, x363 y612 w576 c0x0081DA gProcDoc BackgroundTrans, VE Procedure for Accelerator V3 (Google Drive)
Gui, Add, Text, x363 y650 w576 c0x000000 gHotkeys BackgroundTrans, View Hotkeys for VE Accelerator V3
Gui, Font, s12, Montserrat Light
Gui, Add, Text, x70 y650 w576 c0x009245 BackgroundTrans, developed by @yuvraj
Gui, Show, w1000 h700, Up Learn VE Quick Start Guide
FrameShadow(ULVEXGui)
ChangeWindowIcon(IconFile, ULVEXGui)
OnMessage(0x200,"WM_MOUSEMOVE")
return



CloseApp:
	ExitApp
return

ProcDoc:
Run https://docs.google.com/document/d/1je8btHvzW6Lg29ah8jakAioJmHuR1BkijytX36VRy8M/edit?usp=sharing
return

Hotkeys:
	Gui, HKI:New, +Caption +Border +HwndHKI, "Hotkeys Index"
	Gui, Add, Picture, w600 h500 x0 y0, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\VEQSG\Back\%Scale%x\Hotkeys.png
	Gui, Show, w600 h500, Up Learn VE Hotkey Index
	FrameShadow(HKI)
	ChangeWindowIcon(IconFile, HKI)
	OnMessage(0x200,"WM_MOUSEMOVE")
return









OnMessage(0x0201, "WM_LBUTTONDOWN")
WS_POPUP = 0x80000000
WS_CHILD = 0x40000000
WS_CHILD2 = 0x20000000
WM_MOUSEMOVE = 0x200


ChangeWindowIcon(IconFile, hWnd) {
   ;hWnd  := WinExist(WinSpec)
    if (!hWnd){
		MsgBox, 262160, Up Learn VE Accelerator Installer,Error!`nThe installer cannot continue.`n`nError code: 0x000F52`nPM @yuvraj for help.
        return 
    }
    hIcon := DllCall("LoadImage", uint, 0, str, IconFile, uint, 1, int, 0, int, 0, uint, LR_LOADFROMFILE:=0x10)
    if (!hIcon)
	      Throw "Icon file missing or invalid in `nChangeWindowIcon(" IconFile ", " WinSpec ")`n`n"
    SendMessage, WM_SETICON:=0x80, ICON_SMALL2:=0, hIcon,, ahk_id %hWnd%  ; Set the window's small icon
    SendMessage, WM_SETICON:=0x80, ICON_BIG:=1   , hIcon,, ahk_id %hWnd% ; Set the window's big icon to the same one.
    Return
} 

WM_MOUSEMOVE(wParam, lParam) {
	MouseGetPos,mX,mY,, ctrl

	if (mX > Scale*960 && mY < Scale*32) {
		GuiControl, Move, closeBackG, w40 h32
		GuiControl +c0xFFFFFF, closeButton
		Sleep 20
	  } else {
		GuiControl, Move, closeBackG, w-2
		GuiControl +c0x000000, closeButton
		Sleep 20
}
}

FrameShadow(HGui) {
	DllCall("dwmapi\DwmIsCompositionEnabled","IntP",_ISENABLED) ; Get if DWM Manager is Enabled
	if !_ISENABLED ; if DWM is not enabled, Make Basic Shadow
		DllCall("SetClassLong","UInt",HGui,"Int",-26,"Int",DllCall("GetClassLong","UInt",HGui,"Int",-26)|0x20000)
	else {
		VarSetCapacity(_MARGINS,16)
		NumPut(1,&_MARGINS,0,"UInt")
		NumPut(1,&_MARGINS,4,"UInt")
		NumPut(1,&_MARGINS,8,"UInt")
		NumPut(1,&_MARGINS,12,"UInt")
		DllCall("dwmapi\DwmSetWindowAttribute", "Ptr", HGui, "UInt", 2, "Int*", 2, "UInt", 4)
		DllCall("dwmapi\DwmExtendFrameIntoClientArea", "Ptr", HGui, "Ptr", &_MARGINS)
	}
}

WM_LBUTTONDOWN(wParam, lParam, msg, hwnd) {
	static init := OnMessage(0x0201, "WM_LBUTTONDOWN")
	PostMessage, 0xA1, 2,,, A
}