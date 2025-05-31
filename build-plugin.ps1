<#
.SYNOPSIS
    Packages a WordPress plugin for installation.

.DESCRIPTION
    Cleans, versions, and zips a WordPress plugin folder, excluding dev clutter.
    Intended for Windows dev environments targeting Linux WordPress servers.

.NOTES
    Author: Skippy the Code Slayer + Big G
#>

$pluginSlug = "rank-rocket-schema"
$versionFile = ".\rank-rocket-schema.php"
$buildFolder = "build"
$zipName = "$pluginSlug.zip"

# Load version from plugin header
$versionPattern = 'Version:\s*([\d\.]+)'
$version = Select-String -Path $versionFile -Pattern $versionPattern | ForEach-Object {
    ($_ -match $versionPattern) | Out-Null
    $matches[1]
}

if (-not $version) {
    Write-Host "❌ Unable to extract version from plugin file. Aborting." -ForegroundColor Red
    exit 1
}

# Create clean temp build directory
$tempDir = Join-Path $env:TEMP "$pluginSlug-build"
Remove-Item -Recurse -Force $tempDir -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Path $tempDir | Out-Null

# Copy plugin files to temp dir, excluding dev files
Get-ChildItem -Recurse -File | Where-Object {
    $_.FullName -notmatch '\\(\.git|\.vscode|tests|build|bin|node_modules|vendor)\\'
} | ForEach-Object {
    $dest = Join-Path $tempDir $_.FullName.Substring((Get-Location).Path.Length + 1)
    New-Item -ItemType Directory -Path (Split-Path $dest) -Force | Out-Null
    Copy-Item $_.FullName -Destination $dest
}

# Create build folder
New-Item -ItemType Directory -Force -Path $buildFolder | Out-Null

# Create the zip
$zipPath = Join-Path $buildFolder "$pluginSlug-v$version.zip"
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
Compress-Archive -Path "$tempDir\*" -DestinationPath $zipPath

# Cleanup
Remove-Item -Recurse -Force $tempDir

Write-Host "✅ Plugin packaged as $zipPath" -ForegroundColor Green
