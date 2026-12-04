# SteerMesh installer for Windows
# Usage: irm https://raw.githubusercontent.com/SteerMesh/homebrew-tap/main/install.ps1 | iex

$ErrorActionPreference = 'Stop'

# Resolve the latest published version for a release-tag prefix (e.g. "mesh")
# from this repo's own Releases API, so we never hardcode a
# version that goes stale. Releases here are tagged "<prefix>-vX.Y.Z" and the
# API returns them newest-first.
function Resolve-Latest($prefix) {
    try {
        $releases = Invoke-RestMethod "https://api.github.com/repos/SteerMesh/homebrew-tap/releases"
        $tag = ($releases | Where-Object { $_.tag_name -like "$prefix-v*" } | Select-Object -First 1).tag_name
        if ($tag) { return $tag.Substring($prefix.Length + 1) }
        return $null
    } catch {
        return $null
    }
}

$VERSION_MESH = Resolve-Latest 'mesh'
$INSTALL_DIR = "$env:LOCALAPPDATA\SteerMesh\bin"

if (-not $VERSION_MESH) {
    Write-Host 'Could not resolve latest mesh release from homebrew-tap. Check: https://github.com/SteerMesh/homebrew-tap/releases' -ForegroundColor Red
    exit 1
}

Write-Host 'SteerMesh Installer (Windows)' -ForegroundColor Cyan
Write-Host "  Install dir: $INSTALL_DIR"
Write-Host ''

# Create install directory
if (!(Test-Path $INSTALL_DIR)) {
    New-Item -ItemType Directory -Path $INSTALL_DIR -Force | Out-Null
}

# Download mesh
Write-Host 'Installing mesh...' -ForegroundColor Green
$meshUrl = "https://github.com/SteerMesh/homebrew-tap/releases/download/mesh-$VERSION_MESH/mesh-windows-amd64.tar.gz"
$meshTar = "$env:TEMP\mesh-windows-amd64.tar.gz"
Invoke-WebRequest -Uri $meshUrl -OutFile $meshTar -UseBasicParsing
tar xzf $meshTar -C $INSTALL_DIR
Remove-Item $meshTar -Force
Write-Host "  OK mesh $VERSION_MESH" -ForegroundColor Green

# Add to PATH if not already there
$currentPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if ($currentPath -notlike "*$INSTALL_DIR*") {
    [Environment]::SetEnvironmentVariable('Path', "$INSTALL_DIR;$currentPath", 'User')
    Write-Host ''
    Write-Host "  Added $INSTALL_DIR to your PATH" -ForegroundColor Yellow
    Write-Host '  Restart your terminal for PATH changes to take effect.' -ForegroundColor Yellow
} else {
    Write-Host ''
    Write-Host "  $INSTALL_DIR already in PATH" -ForegroundColor Green
}

Write-Host ''
Write-Host 'Done! Next steps:' -ForegroundColor Cyan
Write-Host '  mesh setup'
Write-Host '  mesh install dev'
Write-Host '  mesh chat --agent orchestrator'
Write-Host ''
Write-Host 'Add mates when you need them: mesh mates install <name>'
