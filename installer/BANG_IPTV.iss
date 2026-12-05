[Setup]
AppId=BANGIPTV
AppName=BANG IPTV
AppVersion=4.1.0.4
AppVerName=BANG IPTV 4.1 Beta 4
AppPublisher=sacuar
AppPublisherURL=https://github.com/sacuar/MyIPTV
DefaultDirName={localappdata}\Programs\BANG IPTV
DefaultGroupName=BANG IPTV
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..\release
OutputBaseFilename=BANG_IPTV_4.1_Beta4_Setup_x64
SetupIconFile=..\assets\iptv_icon.ico
UninstallDisplayIcon={app}\BANG_IPTV.exe
WizardStyle=modern
WizardImageFile=..\assets\setup_welcome.bmp
WizardSmallImageFile=..\assets\setup_header.bmp
DisableWelcomePage=no
Compression=lzma2
SolidCompression=yes
VersionInfoCompany=sacuar
VersionInfoDescription=BANG IPTV Windows Setup
VersionInfoVersion=4.1.0.4
CloseApplications=yes

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"

[Files]
Source: "..\dist\BANG_IPTV\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\docs\VLC-RUNTIME.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\BANG IPTV"; Filename: "{app}\BANG_IPTV.exe"; WorkingDir: "{app}"
Name: "{group}\Uninstall BANG IPTV"; Filename: "{uninstallexe}"
Name: "{userdesktop}\BANG IPTV"; Filename: "{app}\BANG_IPTV.exe"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\BANG_IPTV.exe"; Description: "Launch BANG IPTV"; Flags: nowait postinstall skipifsilent
