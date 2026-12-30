Unicode true
RequestExecutionLevel user
SetCompressor /SOLID lzma
ManifestDPIAware true
Name "Branchfinch"
OutFile "Branchfinch-Setup-x64.exe"
InstallDir "$LOCALAPPDATA\Programs\Branchfinch"
VIProductVersion "0.1.0.0"
VIAddVersionKey "ProductName" "Branchfinch"
VIAddVersionKey "CompanyName" "FelipeMartz"
VIAddVersionKey "FileDescription" "Branchfinch for Windows"
VIAddVersionKey "FileVersion" "0.1.0"
VIAddVersionKey "LegalCopyright" "Copyright FelipeMartz"

!include "MUI2.nsh"
!include "x64.nsh"
!define MUI_ICON "branchfinch.ico"
!define MUI_UNICON "branchfinch.ico"
!define UNINSTALL_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\Branchfinch"
!define MUI_WELCOMEPAGE_TITLE "Install Branchfinch"
!define MUI_WELCOMEPAGE_TEXT "Install Branchfinch for your Windows account and add Open in Branchfinch to File Explorer.$\r$\n$\r$\nYou need Git for Windows 2.40 or later on your PATH. Close any open Branchfinch windows before updating."
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\branchfinch.exe"
!define MUI_FINISHPAGE_RUN_PARAMETERS "--pick"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Function .onInit
  ${IfNot} ${RunningX64}
    MessageBox MB_ICONSTOP "Branchfinch requires 64-bit Windows." /SD IDOK
    Abort
  ${EndIf}
  SearchPath $0 "git.exe"
  ${If} $0 == ""
    MessageBox MB_ICONEXCLAMATION|MB_OKCANCEL "Git was not found. Install Git for Windows from https://git-scm.com/download/win before opening Branchfinch." /SD IDOK IDOK +2
    Abort
  ${EndIf}
FunctionEnd

!macro ExplorerMenu key folder
  WriteRegStr HKCU "Software\Classes\${key}\shell\Branchfinch" "" "Open in Branchfinch"
  WriteRegStr HKCU "Software\Classes\${key}\shell\Branchfinch" "Icon" '"$INSTDIR\branchfinch.exe",0'
  WriteRegStr HKCU "Software\Classes\${key}\shell\Branchfinch\command" "" '"$INSTDIR\branchfinch.exe" "${folder}\."'
!macroend

Section "Branchfinch"
  SetRegView 64
  SetOutPath "$INSTDIR"
  File "branchfinch.exe"
  File "LICENSE"
  File "Blood-notices.txt"
  !ifdef VC_RUNTIME
    File /oname=vcruntime140.dll "${VC_RUNTIME}"
  !endif
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$SMPROGRAMS\Branchfinch.lnk" "$INSTDIR\branchfinch.exe" "--pick"
  !insertmacro ExplorerMenu "Directory" "%1"
  !insertmacro ExplorerMenu "Directory\Background" "%V"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayName" "Branchfinch"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayVersion" "0.1.0"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayIcon" "$INSTDIR\branchfinch.exe"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "Publisher" "FelipeMartz"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "NoModify" 1
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "NoRepair" 1
  System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
SectionEnd

Section "Uninstall"
  SetRegView 64
  DeleteRegKey HKCU "Software\Classes\Directory\shell\Branchfinch"
  DeleteRegKey HKCU "Software\Classes\Directory\Background\shell\Branchfinch"
  DeleteRegKey HKCU "${UNINSTALL_KEY}"
  Delete "$SMPROGRAMS\Branchfinch.lnk"
  Delete "$INSTDIR\branchfinch.exe"
  Delete "$INSTDIR\LICENSE"
  Delete "$INSTDIR\Blood-notices.txt"
  !ifdef VC_RUNTIME
    Delete "$INSTDIR\vcruntime140.dll"
  !endif
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
SectionEnd
