#define MyAppName "AMR Windows Utility"
#define MyAppVersion "0.1"
#define MyAppPublisher "AMR"
#define MyAppExeName "AMR_Windows_Utility.ps1"

[Setup]
AppId={{B2D4B9A1-0F4D-4B68-9A11-4C3E9A2F71D8}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\AMR Windows Utility
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputDir=Output
OutputBaseFilename=AMR_Windows_Utility_Setup_v{#MyAppVersion}
SetupIconFile=..\Portable\AMR_Windows_Utility.ico
UninstallDisplayIcon={app}\AMR_Windows_Utility.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin
CloseApplications=yes
RestartApplications=no
Uninstallable=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
Source: "..\Portable\AMR_Windows_Utility.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\Portable\AMR_Windows_Utility.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\Portable\AMR_Windows_Utility_Icon.png"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\Portable\Run_AMR_Utility.cmd"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\Portable\Run_AMR_Utility.vbs"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{sys}\wscript.exe"; Parameters: "//B //NoLogo ""{app}\Run_AMR_Utility.vbs"""; WorkingDir: "{app}"; IconFilename: "{app}\AMR_Windows_Utility.ico"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{sys}\wscript.exe"; Parameters: "//B //NoLogo ""{app}\Run_AMR_Utility.vbs"""; WorkingDir: "{app}"; IconFilename: "{app}\AMR_Windows_Utility.ico"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[Run]
Filename: "{sys}\wscript.exe"; Parameters: "//B //NoLogo ""{app}\Run_AMR_Utility.vbs"""; WorkingDir: "{app}"; Description: "Launch {#MyAppName}"; Flags: postinstall nowait skipifsilent

[UninstallDelete]
; Preserve %ProgramData%\AMR-Utility: backups, logs, exports and user data.
