# SPDX-License-Identifier: GPL-3.0-only
param([Parameter(Mandatory)][string]$PublicKey)
$ErrorActionPreference = 'Stop'
Push-Location (Split-Path -Parent $PSScriptRoot)
try {
    $r = Get-Content -Raw release.json | ConvertFrom-Json
    if ($r.tag -ne "android-v$($r.versionName)" -or $r.make_latest -cne 'false') { throw 'Invalid release metadata' }
    if ($PublicKey -cnotmatch '^[A-Za-z0-9+/]{43}=$' -or [Convert]::FromBase64String($PublicKey).Length -ne 32) { throw 'Expected a Base64 Ed25519 public key' }
    foreach ($inputFile in @('.toolchain/native/ffmpeg-arm64.aar','.toolchain/native/launcher/arm64-v8a/libqueueexec.so')) {
        if (-not (Test-Path -LiteralPath $inputFile -PathType Leaf)) { throw "Missing $inputFile. See README.md" }
    }
    & .\gradlew.bat '-PgithubRelease=true' "-PgithubVersion=$($r.versionName)" "-PgithubVersionCode=$($r.versionCode)" "-PandroidUpdatePublicKey=$PublicKey" :app:assembleGithub
    if ($LASTEXITCODE) { throw 'Unsigned build failed' }
} finally { Pop-Location }
