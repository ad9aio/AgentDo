# AgentDo (ad9.io) Windows Installer Script - Pure ASCII (No UTF-8 BOM)
# Usage: irm https://ad9.io/win | iex
# Override for local E2E: $env:AD9_BASE_URL = "http://127.0.0.1:8080"; irm "$env:AD9_BASE_URL/win" | iex

$ErrorActionPreference = "Stop"

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
} catch {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
}

$BaseUrl = if ($env:AD9_BASE_URL -and $env:AD9_BASE_URL.Trim().Length -gt 0) {
    $env:AD9_BASE_URL.TrimEnd("/")
} else {
    "https://ad9.io"
}

$InstallRoot = Join-Path $env:LOCALAPPDATA "AD9"
$AppDir = Join-Path $InstallRoot "app"
$AppExe = Join-Path $AppDir "AgentDo.exe"
$TempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("ad9-install-" + [Guid]::NewGuid().ToString("N"))

New-Item -ItemType Directory -Force -Path $TempDir | Out-Null
New-Item -ItemType Directory -Force -Path $AppDir | Out-Null

Write-Host "[AgentDo] Base URL: $BaseUrl" -ForegroundColor Cyan

$ManifestUrl = "$BaseUrl/download/windows/manifest.json"
$PortalFallbackUrl = "https://ad9.io/download/windows"
$PrimaryPortalUrl = "$BaseUrl/download/windows"
$PrimaryLocalUrl = "$BaseUrl/download/windows?source=local"
$PortalLocalFallbackUrl = "https://ad9.io/download/windows?source=local"
$ExpectedSha256 = $null
$GithubReleaseUrl = $null
$ManifestDownloadUrl = $null

# Fail closed: the release manifest is the only source of the installer URL and its SHA-256. If it
# cannot be fetched or lacks either, stop here and download nothing (no unverified fallback).
function Stop-ManifestUnavailable([string]$Reason) {
    Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
    $Msg = "couldn't reach $BaseUrl ($Reason); check your network or try again."
    Write-Host "[AgentDo] Error: $Msg" -ForegroundColor Red
    throw "AgentDo install stopped: $Msg"
}

Write-Host "[AgentDo] Fetching release manifest from $ManifestUrl ..."
$Manifest = $null
$ManifestError = $null
try {
    $Manifest = Invoke-RestMethod -Uri $ManifestUrl -UseBasicParsing -TimeoutSec 30
} catch {
    $ManifestError = $_.Exception.Message
}
if ($ManifestError -or (-not $Manifest)) {
    Stop-ManifestUnavailable "release manifest download failed"
}
try {
    if ($Manifest.sha256) {
        $ExpectedSha256 = ($Manifest.sha256.ToString().Trim().ToLowerInvariant())
    }
    if ($Manifest.github_release_url) {
        $GhCand = $Manifest.github_release_url.ToString().Trim()
        if ($GhCand -match "^https?://") {
            $GithubReleaseUrl = $GhCand
        }
    }
    if ($Manifest.download_url) {
        $DlCand = $Manifest.download_url.ToString().Trim()
        if ($DlCand -match "^https?://") {
            $ManifestDownloadUrl = $DlCand
        } elseif ($DlCand.Length -gt 0) {
            $ManifestDownloadUrl = $BaseUrl + $DlCand
        }
    }
} catch {
    $ExpectedSha256 = $null
}
if ((-not $ExpectedSha256) -or ($ExpectedSha256 -notmatch '^[0-9a-f]{64}$')) {
    Stop-ManifestUnavailable "release manifest has no sha256"
}
if ((-not $GithubReleaseUrl) -and (-not $ManifestDownloadUrl)) {
    Stop-ManifestUnavailable "release manifest has no download_url"
}

# Mirrors of the same installer; every download must match the manifest's SHA-256.
$CandidateUrls = New-Object System.Collections.Generic.List[string]
if ($GithubReleaseUrl) {
    $CandidateUrls.Add($GithubReleaseUrl)
}
if ($ManifestDownloadUrl -and (-not $CandidateUrls.Contains($ManifestDownloadUrl))) {
    $CandidateUrls.Add($ManifestDownloadUrl)
}
if (-not $CandidateUrls.Contains($PrimaryPortalUrl)) {
    $CandidateUrls.Add($PrimaryPortalUrl)
}
if (-not $CandidateUrls.Contains($PortalFallbackUrl)) {
    $CandidateUrls.Add($PortalFallbackUrl)
}
if (-not $CandidateUrls.Contains($PrimaryLocalUrl)) {
    $CandidateUrls.Add($PrimaryLocalUrl)
}
if (-not $CandidateUrls.Contains($PortalLocalFallbackUrl)) {
    $CandidateUrls.Add($PortalLocalFallbackUrl)
}

$InstallerPath = Join-Path $TempDir "AgentDo-Setup.exe"
$Verified = $false
$LastError = $null

foreach ($Url in $CandidateUrls) {
    Write-Host "[AgentDo] Downloading installer from $Url ..."
    try {
        Remove-Item -Force $InstallerPath -ErrorAction SilentlyContinue
        Invoke-WebRequest -Uri $Url -OutFile $InstallerPath -UseBasicParsing -TimeoutSec 120
    } catch {
        $LastError = $_.Exception.Message
        Write-Host "[AgentDo] Download failed from $Url ($LastError); trying next mirror..." -ForegroundColor Yellow
        continue
    }
    if (-not ((Test-Path $InstallerPath) -and ((Get-Item $InstallerPath).Length -gt 0))) {
        $LastError = "empty download"
        Write-Host "[AgentDo] Download from $Url was empty; trying next mirror..." -ForegroundColor Yellow
        continue
    }
    $ActualSha256 = (Get-FileHash -Path $InstallerPath -Algorithm SHA256).Hash.ToLowerInvariant()
    Write-Host "[AgentDo] Downloaded SHA-256: $ActualSha256"
    if ($ActualSha256 -eq $ExpectedSha256) {
        $Verified = $true
        Write-Host "[AgentDo] SHA-256 checksum verified." -ForegroundColor Green
        break
    }
    $LastError = "SHA-256 mismatch from $Url (expected $ExpectedSha256, got $ActualSha256)"
    Write-Host "[AgentDo] $LastError; trying next mirror..." -ForegroundColor Yellow
}

if (-not $Verified) {
    Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
    throw "SHA-256 verification failed: no download matched the release checksum; nothing was installed. Last error: $LastError"
}

Write-Host "[AgentDo] Running silent install to $AppDir ..."
$Proc = Start-Process -FilePath $InstallerPath -ArgumentList @("/S", "/D=$AppDir") -Wait -PassThru
if ($Proc.ExitCode -ne 0) {
    Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
    Write-Host "[AgentDo] The installer stopped with code $($Proc.ExitCode). If AgentDo is still running, quit it from the tray and run this command again." -ForegroundColor Red
    throw "AgentDo installer exited with code $($Proc.ExitCode)"
}

# Exit code 0 alone is not proof: verify that AgentDo.exe on disk is the version just installed
# (an older installer could skip an AgentDo.exe that a running AgentDo still held open).
# Expected version: the manifest's "version"; if the manifest has none, the verified installer's
# own version resource. Both compare as major.minor.build.
$ExpectedVersion = $null
if ($Manifest -and $Manifest.version) {
    $VerCand = ($Manifest.version.ToString().Trim() -replace "^[vV]", "" -replace "[-+].*$", "")
    $VerParsed = $null
    if ([System.Version]::TryParse($VerCand, [ref]$VerParsed)) {
        $ExpectedVersion = "$($VerParsed.Major).$($VerParsed.Minor).$([Math]::Max($VerParsed.Build, 0))"
    }
}
if (-not $ExpectedVersion) {
    $Iv = (Get-Item $InstallerPath).VersionInfo
    if ($Iv.ProductMajorPart -or $Iv.ProductMinorPart -or $Iv.ProductBuildPart) {
        $ExpectedVersion = "$($Iv.ProductMajorPart).$($Iv.ProductMinorPart).$($Iv.ProductBuildPart)"
    }
}
$InstalledVersion = "(missing)"
if (Test-Path $AppExe) {
    $Vi = (Get-Item $AppExe).VersionInfo
    $InstalledVersion = "$($Vi.FileMajorPart).$($Vi.FileMinorPart).$($Vi.FileBuildPart)"
}
if ((-not $ExpectedVersion) -or ($InstalledVersion -ne $ExpectedVersion)) {
    Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
    Write-Host "[AgentDo] Install check failed: $AppExe is version $InstalledVersion, expected $ExpectedVersion." -ForegroundColor Red
    Write-Host "[AgentDo] If AgentDo is still running, quit it from the tray and run this command again." -ForegroundColor Red
    throw "AgentDo.exe version check failed (installed $InstalledVersion, expected $ExpectedVersion)"
}
Write-Host "[AgentDo] Installed AgentDo.exe version $InstalledVersion verified." -ForegroundColor Green

$StartupDir = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs\Startup"
if (Test-Path $StartupDir) {
    $ShortcutPath = Join-Path $StartupDir "AgentDo.lnk"
    $WshShell = New-Object -ComObject WScript.Shell
    $Shortcut = $WshShell.CreateShortcut($ShortcutPath)
    $Shortcut.TargetPath = $AppExe
    $Shortcut.WorkingDirectory = $AppDir
    $Shortcut.Description = "AgentDo Desktop AI Companion"
    $Shortcut.Save()
    Write-Host "[AgentDo] Startup shortcut created: $ShortcutPath" -ForegroundColor Green
}

Write-Host "[AgentDo] Launching $AppExe ..." -ForegroundColor Green
Start-Process -FilePath $AppExe -WorkingDirectory $AppDir

Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
Write-Host "[AgentDo] Installation complete!" -ForegroundColor Green
