# Prepare the CI signing environment for the shared Windows installer build.
$ErrorActionPreference = 'Stop'

function Resolve-SignTool([string]$Arch) {
    $sdk = Join-Path ${env:ProgramFiles(x86)} 'Windows Kits/10/bin'
    $tool = Get-ChildItem "$sdk/*/$Arch/signtool.exe" |
        Sort-Object { [version]$_.Directory.Parent.Name } -Descending |
        Select-Object -First 1
    if (!$tool) { throw "Windows SDK SignTool not found for $Arch" }
    return $tool.FullName
}

function Initialize-Signing([string]$Directory) {
    $env:SIGN_PFX = Join-Path $Directory 'publish.pfx'
    [IO.File]::WriteAllBytes($env:SIGN_PFX, [Convert]::FromBase64String($env:CERTIFICATE_BASE64))
    Remove-Item Env:CERTIFICATE_BASE64

    # ISCC signs its input in place. Keep the bundle shared with MSIX untouched.
    $env:SIGN_RUNNER = Join-Path $Directory 'mhabit.exe'
    Copy-Item -LiteralPath "$env:BUNDLE_PATH/mhabit.exe" -Destination $env:SIGN_RUNNER
}

function Invoke-InstallerBuild {
    # ISCC expands $q to a quote and $f to the quoted file being signed.
    $callback = Join-Path $PSScriptRoot 'sign.ps1'
    $env:ISCC_SIGN = '"/Sauthenticode=pwsh -NoProfile -File $q{0}$q $f"' -f $callback
    .\scripts\build_exe.cmd
    if ($LASTEXITCODE) { throw "EXE packaging failed ($LASTEXITCODE)" }
}

if (!$env:CERTIFICATE_BASE64 -or !$env:CERTIFICATE_PASSWORD) {
    throw 'Missing EXE signing credentials'
}
$env:SIGN_TOOL = Resolve-SignTool -Arch $env:BUILD_ARCH
$temp = New-Item -ItemType Directory -Path (Join-Path $env:RUNNER_TEMP ([guid]::NewGuid()))
try {
    Initialize-Signing -Directory $temp.FullName
    Invoke-InstallerBuild
} finally {
    Remove-Item -LiteralPath $temp.FullName -Recurse -Force
}
