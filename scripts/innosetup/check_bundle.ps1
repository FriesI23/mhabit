using namespace System.Reflection.PortableExecutable

$ErrorActionPreference = 'Stop'
$expected = @{ x64 = 'Amd64'; arm64 = 'Arm64' }[$env:BUILD_ARCH]

# Offline bundles can come from a different machine or Flutter SDK.
function Get-PEMachine([string]$Path) {
    $stream = [IO.File]::OpenRead($Path)
    try {
        $reader = [PEReader]::new($stream)
        try {
            return $reader.PEHeaders.CoffHeader.Machine
        } finally {
            $reader.Dispose()
        }
    } finally {
        $stream.Dispose()
    }
}

$runner = if ($env:ISCC_SIGN) { $env:SIGN_RUNNER } else { Join-Path $env:BUNDLE_PATH 'mhabit.exe' }
foreach ($file in $runner, (Join-Path $env:BUNDLE_PATH 'flutter_windows.dll')) {
    $actual = Get-PEMachine $file
    if ($actual -ne $expected) {
        throw "Architecture mismatch for $file (found $actual, expected $expected)"
    }
}
