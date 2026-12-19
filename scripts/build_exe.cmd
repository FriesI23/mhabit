@echo off
setlocal

if not defined ISCC for %%I in (ISCC.exe) do set "ISCC=%%~$PATH:I"
if not defined ISCC if exist "%LocalAppData%\Programs\Inno Setup 6\ISCC.exe" set "ISCC=%LocalAppData%\Programs\Inno Setup 6\ISCC.exe"
if not defined ISCC set "ISCC=%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe"
if not exist "%ISCC%" (
  echo Install Inno Setup 6.5+ or set ISCC to the full path of ISCC.exe. >&2
  exit /b 1
)

if not defined BUILD_ARCH (
  set "BUILD_ARCH=x64"
  call .flutter\bin\dart.bat --version 2>&1 | findstr /C:"windows_arm64" >nul
  if not errorlevel 1 set "BUILD_ARCH=arm64"
)
if not "%BUILD_ARCH%"=="arm64" if not "%BUILD_ARCH%"=="x64" (
  echo Unsupported Windows architecture. >&2
  exit /b 1
)

@rem An existing bundle needs neither Flutter nor a flavor to package.
if not defined BUNDLE_PATH if not defined FLAVOR (
  for /f "tokens=2" %%F in ('findstr /C:"default-flavor:" pubspec.yaml') do set "FLAVOR=%%F"
)
if not defined BUNDLE_PATH (
  call .flutter\bin\flutter.bat build windows --release --flavor "%FLAVOR%"
  if errorlevel 1 exit /b 1
  set "BUNDLE_PATH=build\windows\%BUILD_ARCH%\%FLAVOR%\runner\Release"
  if not defined OUTPUT_DIR set "OUTPUT_DIR=build\windows\%BUILD_ARCH%\%FLAVOR%\installer"
)
for %%I in ("%BUNDLE_PATH%") do set "BUNDLE_PATH=%%~fI"
pwsh -NoProfile -File "%~dp0innosetup\check_bundle.ps1"
if errorlevel 1 exit /b 1

if not defined OUTPUT_DIR set "OUTPUT_DIR=build\windows\%BUILD_ARCH%\installer"
if not defined OUTPUT_NAME set "OUTPUT_NAME=mhabit_%BUILD_ARCH%_setup"
for %%I in ("%OUTPUT_DIR%") do set "ISCC_OUTPUT=%%~fI"

set "CRT="
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
for /f "usebackq delims=" %%I in (`call "%VSWHERE%" -latest -products * -find "VC\Redist\MSVC\*\%BUILD_ARCH%\Microsoft.VC*.CRT\vcruntime140.dll"`) do set "CRT=%%~dpI"
if not defined CRT (
  echo Missing Visual C++ redistributable files for %BUILD_ARCH%. >&2
  exit /b 1
)

"%ISCC%" /Q /O"%ISCC_OUTPUT%" /F"%OUTPUT_NAME%" %ISCC_SIGN% configs\innosetup\mhabit.iss
if errorlevel 1 exit /b 1
set "INSTALLER=%OUTPUT_DIR%\%OUTPUT_NAME%.exe"
pwsh -NoProfile -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "$file = Get-Item -LiteralPath $env:INSTALLER;" ^
  "$hash = (Get-FileHash -LiteralPath $file.FullName).Hash.ToLowerInvariant();" ^
  "Set-Content -LiteralPath ($file.FullName + '.sha256') -Value ($hash + '  ' + $file.Name) -Encoding ascii"
if errorlevel 1 exit /b 1
echo Created "%INSTALLER%"
if defined GITHUB_OUTPUT (
  echo exe-path=%INSTALLER:\=/%>>"%GITHUB_OUTPUT%"
  echo exe-sha256-path=%INSTALLER:\=/%.sha256>>"%GITHUB_OUTPUT%"
)
