#if Ver < EncodeVer(6, 5, 0)
  #error Inno Setup 6.5 or later is required
#endif
#define Bundle GetEnv("BUNDLE_PATH")
#define Signed GetEnv("ISCC_SIGN") != ""
#define Runner Signed ? GetEnv("SIGN_RUNNER") : Bundle + "\mhabit.exe"
#if !FileExists(Bundle + "\data\app.so") || !FileExists(Bundle + "\flutter_windows.dll")
  #error Incomplete Flutter Release bundle
#endif
#if GetStringFileInfo(Runner, PRODUCT_NAME) != "mhabit"
  #error Only the production Table Habit runner can use this installer identity
#endif
#define AppVersion GetFileProductVersion(Runner)
#if AppVersion == ""
  #error Missing application version
#endif
#define Target GetEnv("BUILD_ARCH") == "x64" ? "x64os" : "arm64"
#define Chinese CompilerPath + "Languages\ChineseSimplified.isl"

[Setup]
AppId={{6F42FF37-EE5B-4EC6-BCC0-97A391B5AC48}
AppName=Table Habit
AppVersion={#AppVersion}
AppPublisher=FriesI23
AppPublisherURL=https://github.com/FriesI23/mhabit
DefaultDirName={localappdata}\Programs\Table Habit
DisableDirPage=no
PrivilegesRequired=lowest
ArchitecturesAllowed={#Target}
ArchitecturesInstallIn64BitMode={#Target}
SetupIconFile=..\..\windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\mhabit.exe
CloseApplications=yes
RestartApplications=no
Compression=lzma2/fast
SolidCompression=yes
#if Signed
SignTool=authenticode
SignedUninstaller=yes
#endif

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"
#if FileExists(Chinese)
Name: "zhCN"; MessagesFile: "{#Chinese}"
#endif

[Messages]
#define ReadyText "Note: You can cancel scheduled reminders. Once a notification appears, this version of Table Habit cannot list or dismiss it individually. Dismiss it in Notification Center.%n%nClick Install to continue."
en.ReadyLabel2a={#ReadyText}
en.ReadyLabel2b={#ReadyText}
#if FileExists(Chinese)
#define ReadyTextZh "提示：你可以取消尚未触发的提醒。通知发出后，此版本的 Table Habit 无法列出或逐条清除这些通知。你可以在通知中心手动清除。%n%n点击“安装”继续。"
zhCN.ReadyLabel2a={#ReadyTextZh}
zhCN.ReadyLabel2b={#ReadyTextZh}
#endif

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; Flags: unchecked

[Files]
Source: "{#Runner}"; DestDir: "{app}"; Flags: ignoreversion sign
Source: "{#Bundle}\*.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Bundle}\data\*"; DestDir: "{app}\data"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#GetEnv('CRT')}*.dll"; DestDir: "{app}"

[Icons]
Name: "{userprograms}\Table Habit"; Filename: "{app}\mhabit.exe"
Name: "{userdesktop}\Table Habit"; Filename: "{app}\mhabit.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\mhabit.exe"; Description: "{cm:LaunchProgram,Table Habit}"; Flags: nowait postinstall skipifsilent
