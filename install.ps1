# Copies the personal Firefox configuration into a profile (Windows).
# Work-only preferences (user-work.js) are NOT applied.
# Files are copied, not linked (symlinks need admin rights on Windows): re-run after pulling changes.
#
# Usage:  powershell -ExecutionPolicy Bypass -File .\install.ps1 [-Profile <profile dir>]
#   -Profile  profile folder; defaults to $env:FIREFOX_PROFILE, else the default profile from profiles.ini
[CmdletBinding()]
param([string]$Profile = $env:FIREFOX_PROFILE)

$ErrorActionPreference = 'Stop'
$Repo = $PSScriptRoot
$Stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

function Get-DefaultProfile {
    $base = Join-Path $env:APPDATA 'Mozilla\Firefox'
    $ini = Join-Path $base 'profiles.ini'
    if (-not (Test-Path $ini)) { return $null }

    $sections = @()
    $cur = $null
    foreach ($line in Get-Content $ini) {
        if ($line -match '^\[(.+)\]\s*$') {
            $cur = @{ Section = $Matches[1] }
            $sections += $cur
        } elseif ($cur -and $line -match '^([^=]+)=(.*)$') {
            $cur[$Matches[1].Trim()] = $Matches[2].Trim()
        }
    }

    $inst = $sections | Where-Object { $_.Section -like 'Install*' -and $_.Default } | Select-Object -First 1
    if ($inst) { return Join-Path $base ($inst.Default -replace '/', '\') }

    $prof = $sections | Where-Object { $_.Section -like 'Profile*' -and $_.Default -eq '1' } | Select-Object -First 1
    if (-not $prof) { return $null }
    if ($prof.IsRelative -eq '0') { return $prof.Path -replace '/', '\' }
    return Join-Path $base ($prof.Path -replace '/', '\')
}

if (-not $Profile) { $Profile = Get-DefaultProfile }
if (-not $Profile) { throw 'Could not detect the profile. Pass -Profile or set FIREFOX_PROFILE.' }
if (Get-Process firefox -ErrorAction SilentlyContinue) { throw 'Close Firefox before continuing.' }
if (-not (Test-Path $Profile -PathType Container)) { throw "Profile not found: $Profile" }
Write-Host "Profile: $Profile"

function Install-Item([string]$Name) {
    $src = Join-Path $Repo $Name
    $dst = Join-Path $Profile $Name
    if (-not (Test-Path $src)) { return }
    if (Test-Path $dst) {
        Move-Item $dst "$dst.bak-$Stamp"
        Write-Host "Backed up: $Name.bak-$Stamp"
    }
    Copy-Item $src $dst -Recurse
    Write-Host "Copied: $Name"
}

Install-Item 'user.js'
Install-Item 'chrome'
Install-Item 'containers.json'
Write-Host 'Done. Open Firefox.'
