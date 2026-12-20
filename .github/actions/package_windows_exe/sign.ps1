# ISCC calls this once for each file: runner, uninstaller and installer.
using namespace System.Security.Cryptography.X509Certificates

param([Parameter(Mandatory)][string]$Path)
$ErrorActionPreference = 'Stop'

function Invoke-CodeSigning([string]$File) {
    $arguments = @(
        'sign'
        '/fd', 'SHA256'
        '/tr', 'http://timestamp.digicert.com'
        '/td', 'SHA256'
        '/f', $env:SIGN_PFX
        '/p', $env:CERTIFICATE_PASSWORD
        $File
    )
    & $env:SIGN_TOOL @arguments
    if ($LASTEXITCODE) { throw "SignTool failed for $File" }
}

function Assert-CodeSignature([string]$File, [X509Certificate2]$Publisher) {
    $signature = Get-AuthenticodeSignature -LiteralPath $File
    if ($signature.SignerCertificate.Thumbprint -ne $Publisher.Thumbprint) {
        throw "Unexpected signer for $File"
    }
    if (!$signature.TimeStamperCertificate) { throw "Missing timestamp for $File" }
    if ($signature.Status -eq 'Valid') { return }

    # The runner does not trust our self-signed publisher. Allow only CERT_E_UNTRUSTEDROOT.
    $untrustedRoot = [ComponentModel.Win32Exception]::new(0x800B0109).Message
    if ($Publisher.Subject -ne $Publisher.Issuer -or $signature.StatusMessage -ne $untrustedRoot) {
        throw $signature.StatusMessage
    }
    Write-Warning $signature.StatusMessage
}

$publisher = [X509Certificate2]::new(
    $env:SIGN_PFX, $env:CERTIFICATE_PASSWORD, [X509KeyStorageFlags]::EphemeralKeySet)
try {
    if (!$publisher.HasPrivateKey) { throw 'Missing signing key' }
    Invoke-CodeSigning -File $Path
    Assert-CodeSignature -File $Path -Publisher $publisher
} finally {
    $publisher.Dispose()
}
