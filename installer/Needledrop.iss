; Inno Setup script. Build the program first (build.bat), then:
;   ISCC /DSrcDist=<PyInstaller's dist\Needledrop> /DAppVersion=1.0.0 /O<output folder> installer\Needledrop.iss
[Setup]
AppId={{7C1B7E0A-5B1D-4C55-9E2B-2D6A0F4A9B31}
AppName=Needledrop
AppVersion={#AppVersion}
AppPublisher=Vinny Powell
DefaultDirName={autopf}\Needledrop
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
DisableProgramGroupPage=yes
OutputBaseFilename=Needledrop-Setup-{#AppVersion}
SetupIconFile=..\needledrop.ico
UninstallDisplayIcon={app}\Needledrop.exe
LicenseFile=..\LICENSE.txt
WizardStyle=modern
Compression=lzma2/normal
SolidCompression=yes
LZMAUseSeparateProcess=yes

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

; Uninstalling removes the program only: recordings and settings in %LOCALAPPDATA%\Needledrop and saved music stay.
[Files]
Source: "{#SrcDist}\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs ignoreversion
Source: "..\LICENSE.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\THIRD-PARTY-NOTICES.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSES\*"; DestDir: "{app}\LICENSES"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{autoprograms}\Needledrop"; Filename: "{app}\Needledrop.exe"
Name: "{autodesktop}\Needledrop"; Filename: "{app}\Needledrop.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\Needledrop.exe"; Description: "Open Needledrop"; Flags: nowait postinstall skipifsilent
