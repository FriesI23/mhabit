# Run on disposable Windows runners only. Never reuse an installed user's profile.
param([Parameter(Mandatory)][string]$Installer)
$ErrorActionPreference = 'Stop'
$profileDir = Join-Path $env:APPDATA 'io.github.friesi23\mhabit'
$key = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\{6F42FF37-EE5B-4EC6-BCC0-97A391B5AC48}_is1'
$shortcut = Join-Path ([Environment]::GetFolderPath('Programs')) 'Table Habit.lnk'
if ((Test-Path $profileDir) -or (Test-Path $key) -or (Test-Path $shortcut)) {
    throw 'Use a clean Windows test account'
}
$dir = Join-Path $env:TEMP "Table Habit $([guid]::NewGuid())"
$exe = Join-Path $dir 'mhabit.exe'
$db = Join-Path $profileDir 'mhabit.db'
function Invoke-Setup($Path, $Options) {
    $process = Start-Process $Path -WindowStyle Hidden -Wait -PassThru -ArgumentList (
        "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP- $Options")
    if ($process.ExitCode) { throw "$Path exited with $($process.ExitCode)" }
}

if ((Get-FileHash $Installer).Hash -ne (Get-Content "$Installer.sha256").Split(' ')[0]) {
    throw 'Installer checksum mismatch'
}
try {
    Invoke-Setup $Installer ('/DIR="' + $dir + '"')
    if (!(Test-Path $shortcut) -or !(Test-Path $key)) { throw 'Missing shortcut or uninstall entry' }
    $app = Start-Process $exe -WindowStyle Hidden -PassThru
    try {
        for ($i = 0; $i -lt 60 -and !$app.HasExited -and !(Test-Path $db); $i++) {
            Start-Sleep -Seconds 1
        }
        if ($app.HasExited -or !(Test-Path $db)) { throw 'Installed application failed to initialize' }
    } finally {
        if (!$app.HasExited) {
            if (!$app.CloseMainWindow() -or !$app.WaitForExit(10000)) { $app.Kill(); $app.WaitForExit() }
        }
    }
    $hash = (Get-FileHash $db).Hash
    Invoke-Setup $Installer
    if (!(Test-Path $exe) -or (Get-FileHash $db).Hash -ne $hash) { throw 'Reinstall failed' }
} finally {
    $uninstaller = Join-Path $dir 'unins000.exe'
    if (Test-Path $uninstaller) { Invoke-Setup $uninstaller }
}
if ((Test-Path $dir) -or (Test-Path $shortcut) -or (Test-Path $key) -or (Get-FileHash $db).Hash -ne $hash) {
    throw 'Uninstall left program files or changed user data'
}
