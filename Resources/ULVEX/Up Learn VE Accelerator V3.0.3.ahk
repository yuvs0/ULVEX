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
;	#Include Resources\InstallerAssets\CustomFont.ahk
	SetTitleMatchMode, 2


;	Config/Init
	global currentVer := "3.0.3"
	stop := 1
	presReady := 1
	guienabled := 1
	global lastClick := A_TickCount
	global pauseTime
	sleep 500
	global recImgFile := "Blank"
	global fileImgFile := "Blank"
	global timelineImgFile := "Blank"	
	ShowGUI()



;Defining behaviour for F2 -> PowerPoint Accelerator Clicker Initiate/Halt
F2::
If(stop){
	ControlSend, , R, PowerPoint Presenter View
	InfoDisp.TDisp("Recording Started")
	InfoDisp.GuiDisp("recImg", "RecStart")
	stop := 0
	presReady := 0
	SetTimer, ClickerLoop, 8000
} else {
	InfoDisp.TDisp("Recording Stopped")
	InfoDisp.GuiDisp("recImg", "Blank")
	stop := 1
	presReady := 1
}
return

^F2::
InfoDisp.GuiDisp("fileImg", "PPTExp")
InfoDisp.TDisp("PowerPoint Export Started")
Export()
return

^F3::
InfoDisp.GuiDisp("fileImg", "PrTemp")
InfoDisp.TDisp("Premiere Pro Template Pasted")
curPath := GetActiveExplorerPath()
FileCopy, %A_AppData%\Up Learn\VE Tools\Template\Template.prproj , %curPath%
return

F3::
	SendInput, {NumpadSub}
	SendInput, {Numpad5}
	SendInput, {NumpadDot}
	SendInput, {NumpadEnter}
	InfoDisp.GuiDisp("timelineImg", "SkBwd")
return

F4::
	SendInput, {NumpadAdd}
	SendInput, {Numpad5}
	SendInput, {NumpadDot}
	SendInput, {NumpadEnter}
	InfoDisp.GuiDisp("timelineImg", "SkFwd")
return




/*+F2::
If(!stop){
	ControlSend, , I, PowerPoint Presenter View
	InfoDisp.TDisp("Recording Paused")
	stop := 1
	global timeLeft := A_TickCount - lastClick
}
If(stop){
	ControlSend, , I, PowerPoint Presenter View
	InfoDisp.TDisp("Recording Resumed")
	stop := 0
}
Loop{
	If (!stop) {
		Sleep, % timeLeft
		curppt := ComObjActive("PowerPoint.Application") 
		curppt.ActivePresentation.SlideShowWindow.View.Next
		Sleep, 5000
	} Else {
		Break
	}
}
return
*/



F4 & F3::
F3 & F4::
	guienabled := !guienabled
	Sleep 50
	if (guienabled) {
		ShowGUI()
		InfoDisp.TDisp("Showing Dashboard")
	}
	if (!guienabled) {
		Gui, ULVEX:Destroy
		InfoDisp.TDisp("Dashboard Hidden")
	}
return













ShowGUI(){
global recImg
global fileImg
global timelineImg
	xP := Round(A_ScreenWidth - (310*Scale))
	yP := Round((A_ScreenHeight) - (240*Scale))
	Gui, ULVEX:New, -Caption -Border +AlwaysOnTop +HwndULVEXGui, "Up Learn VE Accelerator"
	Gui, ULVEX:Color, 000000
	;WinSet, TransColor, FFFFFF, % "ahk_id " ULVEXGui
	Gui, ULVEX:Add, Picture, w270 h160 x0 y0 , %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\ULVEXAssets\%Scale%x\Base.png
	Gui, ULVEX:Add, Picture, w200 h25 x60 y42 vrecImg BackgroundTrans, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\ULVEXTextAssets\%Scale%x\%recImgFile%.png
	Gui, ULVEX:Add, Picture, w200 h25 x60 y83 vfileImg BackgroundTrans, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\ULVEXTextAssets\%Scale%x\%fileImgFile%.png
	Gui, ULVEX:Add, Picture, w200 h25 x60 y125 vtimelineImg BackgroundTrans, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\ULVEXTextAssets\%Scale%x\%timelineImgFile%.png
	Gui, ULVEX:Show, w270 h160 x%xP% y%yP%, ULVEX
	EnableBlur(ULVEXGui)
	FrameShadow(ULVEXGui)
	ChangeWindowIcon(A_AppData "\Up Learn\VE Tools\ULVEX\Resources\ULVEX1.ico", ULVEXGui) 
	OnMessage(0x200,"WM_MOUSEMOVE")
}

Export(){
	SendInput, !f
	Sleep, 50
	SendInput, !e
	Sleep, 50
	SendInput, !z
	Sleep, 50
	SendInput, !q
	Sleep, 50
	SendInput, H
	Sleep, 50
	SendInput, {Enter}
	Sleep, 50
	SendInput, {Tab}
	Sleep, 50
	SendInput, U
	Sleep, 50
	SendInput, {Enter}
	Sleep, 50
	SendInput, {Tab}
	Sleep, 50
	SendInput, 05.00
	Sleep, 50
	SendInput, {Enter}
	Sleep, 50
	SendInput, {Left}
	Sleep, 50
	SendRaw, (unedited)
	Sleep, 50
	SendInput, {Space}
	Sleep, 50
	SendInput, {Enter}
}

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

EnableBlur(hWnd) {
  ;Function by qwerty12 and jNizM (found on https://autohotkey.com/boards/viewtopic.php?t=18823)

  ;WindowCompositionAttribute
  WCA_ACCENT_POLICY := 19
 
  ;AccentState
  ACCENT_DISABLED := 0,
  ACCENT_ENABLE_GRADIENT := 1,
  ACCENT_ENABLE_TRANSPARENTGRADIENT := 2,
  ACCENT_ENABLE_BLURBEHIND := 3,
  ACCENT_INVALID_STATE := 4

  accentStructSize := VarSetCapacity(AccentPolicy, 4*4, 0)
  NumPut(ACCENT_ENABLE_BLURBEHIND, AccentPolicy, 0, "UInt")
 
  padding := A_PtrSize == 8 ? 4 : 0
  VarSetCapacity(WindowCompositionAttributeData, 4 + padding + A_PtrSize + 4 + padding)
  NumPut(WCA_ACCENT_POLICY, WindowCompositionAttributeData, 0, "UInt")
  NumPut(&AccentPolicy, WindowCompositionAttributeData, 4 + padding, "Ptr")
  NumPut(accentStructSize, WindowCompositionAttributeData, 4 + padding + A_PtrSize, "UInt")
 
  DllCall("SetWindowCompositionAttribute", "Ptr", hWnd, "Ptr", &WindowCompositionAttributeData)
}

GetActiveExplorerPath(){
	explorerHwnd := WinActive("ahk_class CabinetWClass")
	if (explorerHwnd)
	{
		for window in ComObjCreate("Shell.Application").Windows
		{
			if (window.hwnd==explorerHwnd)
			{
				return window.Document.Folder.Self.Path
			}
		}
	} ; Credit to AlexV https://www.autohotkey.com/boards/viewtopic.php?t=69925
}

;Class for displaying information to user
Class InfoDisp{
	
	;Method for communicating with user using ToolTips
	TDisp(whattosay, howlong:=750){
		ToolTip, %whattosay%
		SetTimer, TTUD, -%howlong%
	}
	
	;Method to clear current ToolTip
	TDispOff(){
		ToolTip,
	}
	
	GuiDisp( box, message){
		GuiControl, ULVEX: ,%box%,%A_AppData%\Up Learn\VE Tools\ULVEX\Resources\ULVEXTextAssets\%Scale%x\%message%.png
		Switch box {
		
			Case "recImg":
;				If (message="RecStart") {
;					SetTimer, PPTRecording, 3000
;				}
				global lastRecImg := message
				global recImgFile := message
			return
			Case "fileImg":
				If (message!="Blank") {
					global lastFileUpdate := A_TickCount
					SetTimer, ClearGuiFileBar, 1800
				}
				global fileImgFile := message
			return
			Case "timelineImg":
				If (message!="Blank") {
					global lastTimelineUpdate := A_TickCount
					SetTimer, ClearGuiTimelineBar, 800
				}
				global timelineImgFile := message
			return
			
		}
	}
}

TTUD: 
InfoDisp.TDispOff()
Return

ClickerLoop:
	Loop{
		If (!stop) {
			InfoDisp.GuiDisp("recImg","NowRec")
			curppt := ComObjActive("PowerPoint.Application") 
			curppt.ActivePresentation.SlideShowWindow.View.Next
			lastClick := A_TickCount
			Sleep, 5000
		} Else {
			Break
		}
	}
return

; PPTRecording:
; if (lastRecImg = "RecStart") {
; 	InfoDisp.GuiDisp("recImg","NowRec")
; }
; return

ClearGuiFileBar:
While (A_TickCount > (lastFileUpdate + 2000)) {
	InfoDisp.GuiDisp("fileImg","Blank")
	Break
}
return

ClearGuiTimelineBar:
While (A_TickCount > (lastTimelineUpdate + 1000)) {
	InfoDisp.GuiDisp("timelineImg","Blank")
	Break
}
return