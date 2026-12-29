;	UP LEARN VIDEO EDITING ACCELERATOR (ULVEX)
;	INSTALLATION TOOL
;	VERSION 3.0.3

{ ;	Init Tags
	#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
;	#Warn  ; Enable warnings to assist with detecting common errors.
	SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
	SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
	#SingleInstance force
	SetWinDelay, -1
	global Scale = % Round(A_ScreenDPI/96, 2)
	#Include Resources\InstallerAssets\CustomFont.ahk
}

{ ;	Config/Init
	global var := 1
	global IconFile := A_ScriptDir "\Resources\InstallerAssets\Icon\ULVEXInstallerIcon.ico"
	global loadSleepTime := 0
	global sleepTime := 150
	global currentVer := "3.0.3"
	global loadingIncAmt := 1000/7
	global loadingSpeed := 3
	global verbose := 1
	global changesMade := 0
	global currentStep := 0
	global step := -1
	global smCreate := 1
	global newStep := 500
	global filesIns := 0
	
	global loadProgAmt := 0
	global sysCheckProgAmt := 0
	global copyProgAmt := 0
	global startProgAmt := 0
	global validProgAmt := 0
	global cleanProgAmt := 0
}

{ ; Fonts
	MontserratBold := New CustomFont("Resources\Fonts\Montserrat-Bold.ttf")
	MontserratSemibold := New CustomFont("Resources\Fonts\Montserrat-SemiBold.ttf")
	MontserratMedium := New CustomFont("Resources\Fonts\Montserrat-Medium.ttf")
	MontserratRegular := New CustomFont("Resources\Fonts\Montserrat-Regular.ttf")
	MontserratLight := New CustomFont("Resources\Fonts\Montserrat-Light.ttf")
		if (substr(a_osversion, 1, 2) != 10) {
			SegoeMDL2Assets := New CustomFont("Resources\Fonts\segmdl2.ttf")
		}
}

goto Cont

Main0:
if !FileExist("Resources\InstallerAssets\Back\" Scale "x\Splash.png") {
	MsgBox, 262160, Up Learn VE Accelerator Installer,Error: Resource files not found!`nExtract ULVEX install files and try again.`n`nError code: 0x0002EB`nPM @yuvraj for help.
	ExitApp
}
Gui, ULVEX:New, -Caption -Border +HwndULVEXGui, "Up Learn VE Accelerator Installer"
Gui, Add, Picture, w1000 h500 x0 y0, Resources\InstallerAssets\Back\%Scale%x\Splash.png
Gui, Add, Progress, w176 h5 x412 y345 c0x009245 Background0xFFFFFF vloadProg Range0-1000, 0
Gui, Add, Picture, w1 h32 x960 y0 gCloseApp vcloseBackG, Resources\InstallerAssets\Solids\Red.bmp
GuiControl, Move, closeBackG, w-2
Gui, Font, s12, Segoe MDL2 Assets
Gui, Add, Text, x972 y8 c0x000000 gCloseApp vcloseButton BackgroundTrans, % Chr(0xE711)
Gui, Show, w1000 h500, Up Learn VE Tools
FrameShadow(ULVEXGui)
ChangeWindowIcon(IconFile, ULVEXGui)
OnMessage(0x200,"WM_MOUSEMOVE")
Sleep 10
global fileCheckScore := 0
; Checks for ULVET
totalULVET := 0
	resourceFileCheck("ULVET\Template.prproj", totalULVET, loadingIncAmt) ;Check for Pr Template
	resourceFileCheck("ULVET\Up Learn VE Export Settings Preset.epr", totalULVET, loadingIncAmt) ;Check for AME Export Settings Preset
	resourceFileCheck("ULVET\Up Learn VE Keyboard Shortcut Preset.kys", totalULVET, loadingIncAmt) ;Check for Pr Keyboard Shortcuts
	resourceFileCheck("ULVET\Up Learn VE Sequence Preset.sqpreset", totalULVET, loadingIncAmt) ;Check for Pr Sequence Preset
	superCheck(totalULVET, 4, loadingIncAmt) ;Checks all ULVET present
;Checks for ULVEX
totalULVEX := 0
	resourceFileCheck("ULVEX\Up Learn VE Accelerator V" currentVer ".ahk", totalULVEX, loadingIncAmt) ;Check for ULVEX
	resourceFileCheck("ULVEX\Up Learn VE Quick Start Guide V" currentVer ".ahk", totalULVEX, loadingIncAmt) ;Check for VE Quick Start Guide
	superCheck(totalULVEX, 2, loadingIncAmt)
if (fileCheckScore = 2) {
	Gui, Destroy
	Sleep 0
	goto Cont
} else {
	MsgBox, 262160, Up Learn VE Accelerator Installer,Error: Resource files not found!`nExtract ULVEX install files and try again.`n`nError code: 0x0008ED`nPM @yuvraj for help.
}
return





Main1:
Gui, ULVEX:New, -Caption -Border +HwndULVEXGui, "Up Learn VE Accelerator Installer"
Gui, Add, Picture, w1000 h500 x0 y0, Resources\InstallerAssets\Back\%Scale%x\Main.png
Gui, Font, s14 c0x009245, Montserrat SemiBold
Gui, Add, Text, x320 y157 w300 h29 BackgroundTrans, Up Learn VE Accelerator
Gui, Add, Picture, w1 h32 x960 y0 gCloseApp1 vcloseBackG, Resources\InstallerAssets\Solids\Red.bmp
GuiControl, Move, closeBackG, w-2
; Settings outline
Gui, Add, Picture, w125 h1 x311 y411 gSettings vsetT, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, setT, w-2
Gui, Add, Picture, w1 h39 x311 y411 gSettings vsetL, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, setL, w-2
Gui, Add, Picture, w125 h1 x311 y449 gSettings vsetB, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, setB, w-2
Gui, Add, Picture, w1 h39 x436 y411 gSettings vsetR, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, setR, w-2
; Continue outline
Gui, Add, Picture, w122 h1 x783 y411 gCont vconT, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conT, w-2
Gui, Add, Picture, w1 h39 x783 y411 gCont vconL, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conL, w-2
Gui, Add, Picture, w122 h1 x783 y449 gCont vconB, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conB, w-2
Gui, Add, Picture, w1 h39 x905 y411 gCont vconR, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conR, w-2

Gui, Font, s12, Segoe MDL2 Assets
Gui, Add, Text, x972 y8 c0x000000 gCloseApp1 vcloseButton BackgroundTrans, % Chr(0xE711)
Gui, Font, s32 c0x151515, Montserrat Light
Gui, Add, Text, x320 y180 w420 h66 BackgroundTrans, Installation Tool
Gui, Font, s10 c0x000000, Montserrat Medium
Gui, Add, Text, x320 y260 w576 h90 BackgroundTrans, This tool automates the extracting and moving of the Up Learn VE Accelerator and VE Tools files to their correct file locations.`n`nClose this window at any point to cancel installation and rollback changes.`n`nThis tool is completely offline and does not save or transmit any details about you or your system.
Gui, Font, s16, Segoe MDL2 Assets
Gui, Add, Text, x320 y420 c0x000000 gSettings BackgroundTrans, % Chr(0xE713)
Gui, Add, Text, x880 y420 c0x000000 gCont BackgroundTrans, % Chr(0xE76C)
Gui, Font, s14, Montserrat Medium
Gui, Add, Text, x348 y416 c0x000000 gSettings BackgroundTrans, Settings
Gui, Add, Text, x792 y416 c0x000000 gCont BackgroundTrans, Continue
Gui, Font, s10, Montserrat Regular
Gui, Add, Text, x82 y450 w576 c0x009245 BackgroundTrans , developed by @yuvraj
Gui, Show, w1000 h500, Up Learn VE Tools
FrameShadow(ULVEXGui)
ChangeWindowIcon(IconFile, ULVEXGui)
OnMessage(0x200,"WM_MOUSEMOVE")
return





Settings:
Gui, ULVEXSettings:New, -Caption -Border +HwndULVEXSettingsGui, "Up Learn VE Accelerator Installer Settings"
Gui, Add, Picture, w1000 h500 x0 y0, Resources\InstallerAssets\Back\%Scale%x\Settings.png
Gui, Font, s32 c0x151515, Montserrat Light
Gui, Add, Text, x320 y80 w420 h66 BackgroundTrans, Settings
Gui, Add, Picture, w1 h32 x960 y0 gCloseSettings vcloseBackG, Resources\InstallerAssets\Solids\Red.bmp
GuiControl, Move, closeBackG, w-2
Gui, Font, s12, Segoe MDL2 Assets
Gui, Add, Text, x972 y8 c0x000000 gCloseSettings vcloseButton BackgroundTrans, % Chr(0xE711)
Gui, Font, s16, Segoe MDL2 Assets
Gui, Add, Text, x320 y164 c0x000000 gVerboseCheck vverboseCheck BackgroundTrans, % Chr(0xE739)
Gui, Add, Text, x320 y234 c0x000000 gStartMenuCheck vstartMenuCheck BackgroundTrans, % Chr(0xE73A)
Gui, Font, s14, Montserrat Medium
Gui, Add, Text, x348 y157 c0x000000 BackgroundTrans, Enable verbose mode.
Gui, Add, Text, x348 y227 c0x000000 BackgroundTrans, Create start menu shortcuts.
Gui, Font, s10, Montserrat SemiBold
Gui, Add, Text, x348 y183 w576 c0x009245 vverboseExplain BackgroundTrans, The installer will not provide additional details for operations carried out. You will be notified of errors regardless of this setting.
Gui, Add, Text, x348 y253 w576 c0x009245 vstartMenuExplain BackgroundTrans, The installer will create start menu shortcuts.
Gui, ULVEXSettings:Show, w1000 h500, ULVEX Settings
FrameShadow(ULVEXSettingsGui)
ChangeWindowIcon(IconFile, ULVEXSettingsGui)
OnMessage(0x200,"WM_MOUSEMOVE")
if verbose {
	GuiControl ULVEXSettings:, verboseCheck, % Chr(0xE73A)
	GuiControl ULVEXSettings:, verboseExplain, The installer will provide additional details for operations carried out. You will be notified of errors regardless of this setting.
}
if !verbose {
	GuiControl ULVEXSettings:, verboseCheck, % Chr(0xE739)
	GuiControl ULVEXSettings:, verboseExplain, The installer will not provide additional details for operations carried out. You will be notified of errors regardless of this setting.
}
if smCreate {
	GuiControl ULVEXSettings:, startMenuCheck, % Chr(0xE73A)
	GuiControl ULVEXSettings:, startMenuExplain, The installer will create start menu shortcuts.
}
if !smCreate {
	GuiControl ULVEXSettings:, startMenuCheck, % Chr(0xE739)
	GuiControl ULVEXSettings:, startMenuExplain, The installer will not create start menu shortcuts.
}
return




Main2:
changesMade := 1

Gui, ULVEX:New, -Caption -Border +HwndULVEXGui, "Up Learn VE Accelerator Installer"
Gui, Add, Picture, w1000 h500 x0 y0, Resources\InstallerAssets\Back\%Scale%x\Main.png
Gui, Font, s14 c0x009245, Montserrat SemiBold
Gui, Add, Text, x320 y157 w500 h29 BackgroundTrans, Up Learn VE Accelerator Installation Tool
Gui, Add, Picture, w1 h32 x960 y0 gCloseApp1 vcloseBackG, Resources\InstallerAssets\Solids\Red.bmp
GuiControl, Move, closeBackG, w-2

;Draw progress bars
if smCreate {
	bPW1 := 960*0.15
	bPW2 := 960*0.3
	bPW3 := 960*0.15
	bPW4 := 960*0.15
	bPW5 := 960*0.25
}
if !smCreate {
	bPW1 := 965*0.2
	bPW2 := 965*0.4
	bPW3 := 965*0
	bPW4 := 965*0.15
	bPW5 := 965*0.25
}
	bPX1 := 10
	bPX2 := 15 + bPW1
	bPX3 := (smCreate*5) + bPX2 + bPW2
	bPX4 := 5 + bPX3 + bPW3
	bPX5 := 5 + bPX4 + bPW4

Gui, Add, Progress, w%bPW1% h5 x%bPX1% y485 c0x009245 Background0xCFCFCF vsysCheckProg Range0-1000, 0
Gui, Add, Progress, w%bPW2% h5 x%bPX2% y485 c0x009245 Background0xCFCFCF vcopyProg Range0-1000, 0
Gui, Add, Progress, w%bPW3% h5 x%bPX3% y485 c0x009245 Background0xCFCFCF vstartProg Range0-1000, 0
Gui, Add, Progress, w%bPW4% h5 x%bPX4% y485 c0x009245 Background0xCFCFCF vvalidProg Range0-1000, 0
Gui, Add, Progress, w%bPW5% h5 x%bPX5% y485 c0x009245 Background0xCFCFCF vcleanProg Range0-1000, 0

Gui, Font, s16, Segoe MDL2 Assets
Gui, Add, Text, x880 y420 c0x000000 gCont vContSymbol BackgroundTrans, % Chr(0xE76C)
Gui, Font, s14, Montserrat Medium
Gui, Add, Text, x792 y416 c0x000000 gCont vContText BackgroundTrans, Continue
; Continue outline
Gui, Add, Picture, w122 h1 x783 y411 gCont vconT, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conT, w-2
Gui, Add, Picture, w1 h39 x783 y411 gCont vconL, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conL, w-2
Gui, Add, Picture, w122 h1 x783 y449 gCont vconB, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conB, w-2
Gui, Add, Picture, w1 h39 x905 y411 gCont vconR, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conR, w-2
showCont(0)

Gui, Font, s12, Segoe MDL2 Assets
Gui, Add, Text, x972 y8 c0x000000 gCloseApp1 vcloseButton BackgroundTrans, % Chr(0xE711)
Gui, Font, s32 c0x151515, Montserrat Light
Gui, Add, Text, x320 y180 w420 h66 vtextTitle BackgroundTrans, Validating System
Gui, Font, s10 c0x000000, Montserrat Medium
Gui, Add, Text, x320 y260 w576 h90 vmainBody BackgroundTrans, Checking your system for compatibility with Up Learn VE Accelerator and Up Learn VE Tools.
Gui, Font, s8, Montserrat Regular
Gui, Add, Text, x320 y300 w576 c0x009245 BackgroundTrans vDeveloped, developed by @yuvraj
Gui, Show, w1000 h500, Up Learn VE Tools
FrameShadow(ULVEXGui)
ChangeWindowIcon(IconFile, ULVEXGui)
OnMessage(0x200,"WM_MOUSEMOVE")

Sleep %newStep%

;	Check system architecture
If (A_Is64bitOS){
	verboseDialogue("64-bit Windows installed.", 0)
	insProg("sysCheck", 334, sysCheckProgAmt, sleepTime)	
} else {
	verboseDialogue("Could not verify system architecture.`nMake sure you have a 64-bit Windows installed and your system is 64-bit capable.", 1)
	return
}

;	Check Premiere Pro version
GetPremiereProVersion()
If (latestPr != ""){
	verboseDialogue("Premiere Pro " latestPr " detected.", 0)
	insProg("sysCheck", 334, sysCheckProgAmt, sleepTime)	
} else {
	verboseDialogue("Could not find Adobe Premiere Pro installed on your system.`nMake sure you have a supported version installed before running the VE Accelerator installer.", 1)
	return
}

;	Check PPT version
latestPPT := GetPowerPointVersion()
If (latestPPT != ""){
	verboseDialogue("PowerPoint " latestPPT " detected.", 0)
	insProg("sysCheck", 334, sysCheckProgAmt, sleepTime)	
} else {
	verboseDialogue("Could not find Microsoft PowerPoint installed on your system.`nMake sure you have a supported version installed before running the VE Accelerator installer.", 1)
	return
}

goto Cont
return



Main3:
GuiControl ULVEX:, textTitle, Copying Files
GuiControl, Text, mainBody, Copying Up Learn VE Accelerator and Up Learn VE Tools to their correct locations.
copyPerc := 1000/20

Sleep %newStep%

;	Creates directories
verboseDialogue("Creating folders for Up Learn VE Tools", 0)
FileCreateDir, %A_AppData%\Up Learn\VE Tools\ULVEX
	insProg("copy", copyPerc, copyProgAmt, sleepTime)
FileCreateDir, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources
	insProg("copy", copyPerc, copyProgAmt, sleepTime)
FileCreateDir, %A_MyDocuments%\Adobe\Premiere Pro\%latestVersion%\Profile-%A_UserName%\Settings\Custom
	insProg("copy", copyPerc, copyProgAmt, sleepTime)
FileCreateDir, %A_MyDocuments%\Adobe\Premiere Pro\%latestVersion%\Profile-%A_UserName%\Win
	insProg("copy", copyPerc, copyProgAmt, sleepTime)
FileCreateDir, %A_MyDocuments%\Adobe\Adobe Media Encoder\%latestVersion%\Presets
	insProg("copy", copyPerc, copyProgAmt, sleepTime)
FileCreateDir, %A_AppData%\Up Learn\VE Tools\Template
	insProg("copy", copyPerc, copyProgAmt, sleepTime)

;	Copies files and keeps track of copied files
installedFiles := Array()
installedPaths := Array()
verboseDialogue("Copying Up Learn VE Accelerator", 0)
	FileCopy, Resources\ULVEX\Up Learn VE Accelerator V3.0.3.ahk, %A_AppData%\Up Learn\VE Tools\ULVEX\*.*, 1
		fileInstalled("Up Learn VE Accelerator", A_AppData "\Up Learn\VE Tools\ULVEX\Up Learn VE Accelerator V3.0.3.ahk")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Up Learn VE Quick Start Guide", 0)
	FileCopy, Resources\ULVEX\Up Learn VE Quick Start Guide V3.0.3.ahk, %A_AppData%\Up Learn\VE Tools\ULVEX\*.*, 1
		fileInstalled("Up Learn VE Quick Start Guide", A_AppData "\Up Learn\VE Tools\ULVEX\Up Learn VE Quick Start Guide V3.0.3.ahk")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Up Learn VE Premiere Pro Keyboard Shortcut Preset", 0)
	filePath := A_MyDocuments "\Adobe\Premiere Pro\" latestVersion "\Profile-" A_UserName "\Win\"
		FileCopy, Resources\ULVET\Up Learn VE Keyboard Shortcut Preset.kys, %filePath%*.*, 1
			fileInstalled("Up Learn VE Premiere Pro Keyboard Shortcut Preset", filePath "Up Learn VE Keyboard Shortcut Preset.kys")
				insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Up Learn VE Premiere Pro Sequence Preset", 0)
	filePath := A_MyDocuments "\Adobe\Premiere Pro\" latestVersion "\Profile-" A_UserName "\Settings\Custom\"
		FileCopy, Resources\ULVET\Up Learn VE Sequence Preset.sqpreset, %filePath%*.*, 1
			fileInstalled("Up Learn VE Premiere Pro Sequence Preset", filePath "Up Learn VE Sequence Preset.sqpreset")
				insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Up Learn VE AME Export Settings Preset", 0)
	filePath := A_MyDocuments "\Adobe\Adobe Media Encoder\" latestVersion "\Presets\"
		FileCopy, Resources\ULVET\Up Learn VE Export Settings Preset.epr, %filePath%*.*, 1
			fileInstalled("Up Learn VE AME Export Settings Preset", filePath "Up Learn VE Export Settings Preset.epr")
				insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Up Learn VE Premiere Pro Template", 0)
	FileCopy Resources\ULVET\Template.prproj, %A_AppData%\Up Learn\VE Tools\Template\*.*, 1
		fileInstalled("Up Learn VE Premiere Pro Template", A_AppData "\Up Learn\VE Tools\Template\Template.prproj")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Font Engine", 0)
	FileCopy Resources\InstallerAssets\CustomFont.ahk, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\*.*, 1
		fileInstalled("Font Engine", A_AppData "\Up Learn\VE Tools\ULVEX\Resources\CustomFont.ahk")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Up Learn VE Master Requisite Files", 0)
	FileCopyDir, Resources\InstallerAssets\Solids, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\Solids, 1
		fileInstalled("Up Learn VE Master Requisite Files", A_AppData "\Up Learn\VE Tools\ULVEX\Resources\Solids\Red.bmp")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Up Learn VE Accelerator Background Requisite Files", 0)
	FileCopyDir Resources\ULVEX\ULVEXAssets, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\ULVEXAssets, 1
		fileInstalled("Up Learn VE Accelerator Background Requisite Files", A_AppData "\Up Learn\VE Tools\ULVEX\Resources\ULVEXAssets\1.00x\Base.png")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Up Learn VE Accelerator Foreground Requisite Files", 0)
	FileCopyDir Resources\ULVEX\ULVEXTextAssets, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\ULVEXTextAssets, 1
		fileInstalled("Up Learn VE Accelerator Foreground Requisite Files", A_AppData "\Up Learn\VE Tools\ULVEX\Resources\ULVEXTextAssets\1.00x\Blank.png")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Up Learn VE Quick Start Guide Requisite Files", 0)
	FileCopyDir, Resources\InstallerAssets\Back, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\VEQSG\Back, 1
		fileInstalled("Up Learn VE Quick Start Guide Requisite Files", A_AppData "\Up Learn\VE Tools\ULVEX\Resources\VEQSG\Back\1.00x\Main.png")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Montserrat Font Files", 0)
	FileCopyDir, Resources\Fonts, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\Fonts, 1
		fileInstalled("Montserrate Font Files", A_AppData "\Up Learn\VE Tools\ULVEX\Resources\Fonts\Montserrat-Regular.ttf")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
verboseDialogue("Copying Up Learn VE Accelerator Icons", 0)
	FileCopy, Resources\InstallerAssets\Shortcut\ULVEX1.ico, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\*.*, 1
		fileInstalled("Accelerator Icon", A_AppData "\Up Learn\VE Tools\ULVEX\Resources\ULVEX1.ico")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
	FileCopy, Resources\InstallerAssets\Shortcut\ULVEX2.ico, %A_AppData%\Up Learn\VE Tools\ULVEX\Resources\*.*, 1
		fileInstalled("Quick Start Guide Icon", A_AppData "\Up Learn\VE Tools\ULVEX\Resources\ULVEX2.ico")
			insProg("copy", copyPerc, copyProgAmt, sleepTime)
goto Cont
return




Main4:

if smCreate {
	GuiControl ULVEX:, textTitle, Creating Shortcuts
	GuiControl, Text, mainBody, Creating Start Menu shortcuts for Up Learn VE Accelerator.
	copyPerc := 1000/3

	Sleep 50
	
;	Creates directory
verboseDialogue("Creating Start Menu shortcut folder", 0)
	FileCreateDir, %A_AppData%\Microsoft\Windows\Start Menu\Programs\Up Learn
	insProg("start", copyPerc, startProgAmt, sleepTime)
verboseDialogue("Creating Start Menu shortcuts", 0)
	FileCreateShortcut, %A_AppData%\Up Learn\VE Tools\ULVEX\Up Learn VE Accelerator V3.0.3.ahk, 	%A_AppData%\Microsoft\Windows\Start Menu\Programs\Up Learn\Up Learn VE Accelerator.lnk,,,			Up Learn VE Accelerator, 				%A_AppData%\Up Learn\VE Tools\ULVEX\Resources\ULVEX1.ico
		fileInstalled("Accelerator Start Menu Shortcut", A_AppData "\Microsoft\Windows\Start Menu\Programs\Up Learn\Up Learn VE Accelerator.lnk")
			insProg("start", copyPerc, startProgAmt, sleepTime)
	FileCreateShortcut, %A_AppData%\Up Learn\VE Tools\ULVEX\Up Learn VE Quick Start Guide V3.0.3.ahk,				%A_AppData%\Microsoft\Windows\Start Menu\Programs\Up Learn\Up Learn VE Quick Start Guide.lnk,,,	Up Learn VE Quick Start Guide, 	%A_AppData%\Up Learn\VE Tools\ULVEX\Resources\ULVEX2.ico
		fileInstalled("Quick Start Guide Start Menu Shortcut", A_AppData "\Microsoft\Windows\Start Menu\Programs\Up Learn\Up Learn VE Quick Start Guide.lnk")
			insProg("start", copyPerc, startProgAmt, sleepTime)
}

goto Cont
return





Main5:
GuiControl ULVEX:, textTitle, Validating Install
GuiControl, Text, mainBody, Verifying install of Up Learn VE Accelerator and VE Tools.

copyPerc := 1000/(filesIns)
totalFilesChecked := 0

Loop %filesIns% {
	
	curFilePath := installedPaths%A_Index%
	verboseDialogue("Checking for " installedFiles%A_Index% ".", 0)
	fileCheck(curFilePath, totalFilesChecked, "valid", validProgAmt, copyPerc)
		
}

if (totalFilesChecked = filesIns) {
	global installSuccess := 1
	verboseDialogue("Up Learn VE Accelerator and VE Tools 3.0.3 have installed correctly and been verified.`nClick continue to finish", 1)
} else {
	global installSuccess := 0
	verboseDialogue("Could not verify successful install of Up Learn VE Accelerator and VE Tools. Any added files have not been removed from your system.`nSee the procedure document for help with errors`n`nError code: 0x0003A0", 1)
	GuiControl, Move, Developed, y360
}
showCont(1)
return




Main6:
GuiControl, Move, Developed, y300
GuiControl ULVEX:, textTitle, Cleaning Up
GuiControl, Text, mainBody, Cleaning up installer files.
showCont(0)
sleep, % newStep
insProg("clean", 1000, cleanProgAmt, sleepTime)
showCont(1)
return




Main7:
Gui, ULVEX:New, -Caption -Border +HwndULVEXGui, "Up Learn VE Accelerator Installer"
Gui, Add, Picture, w1000 h500 x0 y0, Resources\InstallerAssets\Back\%Scale%x\Main.png
Gui, Font, s14 c0x009245, Montserrat SemiBold
Gui, Add, Text, x320 y157 w500 h29 BackgroundTrans, Up Learn VE Accelerator Installation Tool
Gui, Add, Picture, w1 h32 x960 y0 gCloseApp1 vcloseBackG, Resources\InstallerAssets\Solids\Red.bmp
GuiControl, Move, closeBackG, w-2

Gui, Font, s16, Segoe MDL2 Assets
Gui, Add, Text, x880 y420 c0x000000 gCont vContSymbol BackgroundTrans, % Chr(0xE76C)
Gui, Font, s14, Montserrat Medium
Gui, Add, Text, x792 y416 c0x000000 gCont vContText BackgroundTrans, Continue
; Continue outline
Gui, Add, Picture, w122 h1 x783 y411 gCont vconT, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conT, w-2
Gui, Add, Picture, w1 h39 x783 y411 gCont vconL, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conL, w-2
Gui, Add, Picture, w122 h1 x783 y449 gCont vconB, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conB, w-2
Gui, Add, Picture, w1 h39 x905 y411 gCont vconR, Resources\InstallerAssets\Solids\Grey.png
GuiControl, Move, conR, w-2
showCont(0)

Gui, Font, s12, Segoe MDL2 Assets
Gui, Add, Text, x972 y8 c0x000000 gCloseApp1 vcloseButton BackgroundTrans, % Chr(0xE711)
Gui, Font, s32 c0x151515, Montserrat Light
Gui, Add, Text, x320 y180 w420 h66 vtextTitle BackgroundTrans, Setup Complete
Gui, Font, s10 c0x000000, Montserrat Medium
if (installSuccess) {
	Gui, Add, Text, x320 y260 w576 h90 vmainBody BackgroundTrans, Up Learn VE Tools and VE Accelerator 3.0.3 have been successfully installed on your system.
}
Gui, Font, s8, Montserrat Regular
Gui, Add, Text, x320 y300 w576 c0x009245 BackgroundTrans vDeveloped, developed by @yuvraj
Gui, Show, w1000 h500, Up Learn VE Tools
FrameShadow(ULVEXGui)
ChangeWindowIcon(IconFile, ULVEXGui)
OnMessage(0x200,"WM_MOUSEMOVE")
return










CloseApp:
ExitApp
return

CloseApp1:
ExitApp
return

CloseSettings:
Gui, ULVEXSettings:Destroy
return

VerboseCheck:
verbose := !verbose
goto VerboseRefresh
return

StartMenuCheck:
smCreate := !smCreate
goto StartMenuRefresh
return

VerboseRefresh:
Sleep 80
if verbose {
	GuiControl ULVEXSettings:, verboseCheck, % Chr(0xE73A)
	GuiControl ULVEXSettings:, verboseExplain, The installer will provide additional details for operations carried out. You will be notified of errors regardless of this setting.
}
if !verbose {
	GuiControl ULVEXSettings:, verboseCheck, % Chr(0xE739)
	GuiControl ULVEXSettings:, verboseExplain, The installer will not provide additional details for operations carried out. You will be notified of errors regardless of this setting.
}
return

StartMenuRefresh:
Sleep 80
if smCreate {
	GuiControl ULVEXSettings:, startMenuCheck, % Chr(0xE73A)
	GuiControl ULVEXSettings:, startMenuExplain, The installer will create start menu shortcuts.
}
if !smCreate {
	GuiControl ULVEXSettings:, startMenuCheck, % Chr(0xE739)
	GuiControl ULVEXSettings:, startMenuExplain, The installer will not create start menu shortcuts.
}
return

Cont:
step ++
sleep %newStep%
goto Main%step%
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

if ((mX > Scale*306 && mX < Scale*443) && (mY > Scale*406 && mY < Scale*455)) {
	GuiControl, Move, setT, w125
	GuiControl, Move, setL, w1
	GuiControl, Move, setB, w125
	GuiControl, Move, setR, w1
  }	else {
	GuiControl, Move, setT, w-2
	GuiControl, Move, setL, w-2
	GuiControl, Move, setB, w-2
	GuiControl, Move, setR, w-2
}

if ((mX > Scale*778 && mX < Scale*910) && (mY > Scale*406 && mY < Scale*455)) {
	GuiControl, Move, conT, w122
	GuiControl, Move, conL, w1
	GuiControl, Move, conB, w122
	GuiControl, Move, conR, w1
  }	else {
	GuiControl, Move, conT, w-2
	GuiControl, Move, conL, w-2
	GuiControl, Move, conB, w-2
	GuiControl, Move, conR, w-2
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

setProg(bar, amt){
	GuiControl,, %bar%Prog, %amt%
;	By Yuvraj Sethia
}

insProg(bar, amt, ByRef barAmt, slpTime){
	load := barAmt
	amt := amt + load
	While load < amt {
		setProg(bar, load)
		Sleep 16
		load += loadingSpeed
	}
	setProg(bar, amt)
	barAmt := load
	sleep %slpTime%
;	By Yuvraj Sethia
}

fileCheckTrue(bar, ByRef totalVar, amt, ByRef barProgAmt){
	totalVar ++
	if (bar == "load")
		sleep %loadSleepTime%
	else
		sleep %sleepTime%
	insProg(bar, amt, barProgAmt, 0)
;	By Yuvraj Sethia
}

resourceFileCheck(filepath, ByRef totalVar, amt){
	if FileExist("Resources\" filepath) {
	fileCheckTrue("load", totalVar, amt, loadProgAmt)
	} else {
	sleep %loadSleepTime%
	insProg("load", amt, loadProgAmt, 0)
	}
;	By Yuvraj Sethia
}

fileCheck(filepath, ByRef totalVar, bar, ByRef barProgVar, amt){
	if FileExist(filepath) {
	fileCheckTrue(bar, totalVar, amt, barProgVar)
	} else {
	sleep %sleepTime%
	insProg(bar, amt, barProgVar, 0)
	}
;	By Yuvraj Sethia
}

superCheck(ByRef checkVar, total, amt){
	if (checkVar = total) {
	fileCheckTrue("load", fileCheckScore, amt, loadProgAmt)
	} else {
	sleep %loadSleepTime%
	insProg("load", amt, loadProgAmt, 0)
	}
;	By Yuvraj Sethia
}

verboseDialogue(dialogue, errorMsg){
	if verbose || errorMsg {
		GuiControl, Text, mainBody, %dialogue%
	}
;	By Yuvraj Sethia
}

GetPremiereProVersion(){
	if InStr(FileExist("C:\Program Files\Adobe\Adobe Premiere Pro 2017"), "D") {
      global latestVersion:="11.0"
      global latestPr:="2017"
    }
	if InStr(FileExist("C:\Program Files\Adobe\Adobe Premiere Pro 2018"), "D"){
      global latestVersion:="12.0"
      global latestPr:="2018"
    }
	if InStr(FileExist("C:\Program Files\Adobe\Adobe Premiere Pro 2019"), "D"){
      global latestVersion:="13.0"
      global latestPr:="2019"
    }
	if InStr(FileExist("C:\Program Files\Adobe\Adobe Premiere Pro 2020"), "D"){
      global latestVersion:="14.0"
      global latestPr:="2020"
    }
    if InStr(FileExist("C:\Program Files\Adobe\Adobe Premiere Pro 2021"), "D"){
      global latestVersion:="15.0"
      global latestPr:="2021"
    }
    if InStr(FileExist("C:\Program Files\Adobe\Adobe Premiere Pro 2022"), "D"){
      global latestVersion:="22.0"
      global latestPr:="2022"
    }
    if InStr(FileExist("C:\Program Files\Adobe\Adobe Premiere Pro 2023"), "D"){
      global latestVersion:="23.0"
      global latestPr:="2023"
    }
    if InStr(FileExist("C:\Program Files\Adobe\Adobe Premiere Pro 2024"), "D"){
      global latestVersion:="24.0"
      global latestPr:="2024"
    }
    if InStr(FileExist("C:\Program Files\Adobe\Adobe Premiere Pro 2025"), "D"){
      global latestVersion:="25.0"
      global latestPr:="2025"
    }
;	By Yuvraj Sethia
}

GetPowerPointVersion(){
	if InStr(FileExist("C:\Program Files\Microsoft Office\Office12\"), "D") {
      latest:="2007" 
    }
    if InStr(FileExist("C:\Program Files\Microsoft Office 14\ClientX64\Root\Office14\"), "D") {
      latest:="2010 Click-To-Run"
    }
    if InStr(FileExist("C:\Program Files\Microsoft Office\Office14\"), "D") {
      latest:="2010"
    }
    if InStr(FileExist("C:\Program Files\Microsoft Office 15\ClientX64\Root\Office15\"), "D") {
      latest:="2013 Click-To-Run"
    }
    if InStr(FileExist("C:\Program Files\Microsoft Office\Office15\"), "D") {
      latest:="2013"
    }
    if InStr(FileExist("C:\Program Files (x86)\Microsoft Office 16\ClientX86\Root\Office16\"), "D") {
      latest:="2016/365 Click-To-Run"
    }
    if InStr(FileExist("C:\Program Files (x86)\Microsoft Office\root\Office16\"), "D") {
      latest:="2016/365 Click-To-Run"
    }
    if InStr(FileExist("C:\Program Files\Microsoft Office\root\Office16\"), "D") {
      latest:="2016/365 Click-To-Run"
    }
    if InStr(FileExist("C:\Program Files\Microsoft Office\Office16\"), "D") {
      latest:="2016/365"
    }
	return, latest
;	By Yuvraj Sethia
}

fileInstalled(name, path){
	global
	filesIns ++
	installedPaths%filesIns% := path
	installedFiles%filesIns% := name
;	By Yuvraj Sethia
}

showCont(mode){
GuiControl, Show%mode%, conT
GuiControl, Show%mode%, conL
GuiControl, Show%mode%, conB
GuiControl, Show%mode%, conR
GuiControl, Show%mode%, ContSymbol
GuiControl, Show%mode%, ContText
}