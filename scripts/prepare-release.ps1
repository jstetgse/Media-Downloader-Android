# SPDX-License-Identifier: GPL-3.0-only
[CmdletBinding()]
param([Parameter(Mandatory)][string]$Apk,
      [Parameter(Mandatory)][string]$OutputDir,
      [Parameter(Mandatory)][string]$KeyFile)
$ErrorActionPreference = 'Stop'
if ($PSVersionTable.PSVersion.Major -lt 7) { throw 'PowerShell 7 required' }
if (!$env:ANDROID_UPDATE_PUBLIC_KEY) { throw 'Missing ANDROID_UPDATE_PUBLIC_KEY' }
$root = Split-Path -Parent $PSScriptRoot
$config = Get-Content -Raw (Join-Path $root 'release.json') | ConvertFrom-Json
$keyPath = (Resolve-Path -LiteralPath $KeyFile).ProviderPath
$dest = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputDir)
foreach ($folder in @($root,$dest)) {
    if ($keyPath.StartsWith(($folder.TrimEnd('\','/') + [IO.Path]::DirectorySeparatorChar),[StringComparison]::OrdinalIgnoreCase)) {
        throw 'Keep the signing key outside the source and output directories.'
    }
}
if (Test-Path -LiteralPath $dest) { throw 'Select a new output directory.' }
$psi = [Diagnostics.ProcessStartInfo]::new((Get-Command node -CommandType Application | Select-Object -First 1).Source)
$psi.WorkingDirectory = $root
$psi.UseShellExecute = $false
$psi.RedirectStandardInput = $true
$psi.StandardInputEncoding = [Text.UTF8Encoding]::new($false)
foreach ($value in @((Join-Path $PSScriptRoot 'prepare-release.mjs'),(Resolve-Path -LiteralPath $Apk).ProviderPath,$dest,$config.versionName,$config.versionCode,$keyPath)) {
    $psi.ArgumentList.Add([string]$value)
}
$secret = Read-Host 'Ed25519 PKCS#8 passphrase' -AsSecureString
$ptr = [IntPtr]::Zero
$chars = [char[]]::new($secret.Length)
$proc = $null
try {
    if (!$secret.Length -or $secret.Length -gt 1024) { throw 'Invalid passphrase length' }
    $ptr = [Runtime.InteropServices.Marshal]::SecureStringToGlobalAllocUnicode($secret)
    [Runtime.InteropServices.Marshal]::Copy($ptr,$chars,0,$chars.Length)
    if ([Text.Encoding]::UTF8.GetByteCount($chars) -gt 1024) { throw 'Passphrase exceeds 1024 bytes' }
    $proc = [Diagnostics.Process]::Start($psi)
    $proc.StandardInput.Write($chars,0,$chars.Length)
    $proc.StandardInput.Close()
} finally {
    [Array]::Clear($chars,0,$chars.Length)
    if ($ptr -ne [IntPtr]::Zero) { [Runtime.InteropServices.Marshal]::ZeroFreeGlobalAllocUnicode($ptr) }
    $secret.Dispose()
}
try {
    $proc.WaitForExit()
    if ($proc.ExitCode -ne 0) { throw 'Release preparation failed' }
} finally { $proc.Dispose() }
