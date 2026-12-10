$ErrorActionPreference = "Stop"

# Run this script from the project root in PowerShell:
#   powershell -ExecutionPolicy Bypass -File .\package.ps1
#
# Assumes MSYS2 UCRT64 is installed at C:\msys64 and the game is built
# by the VS Code task into .\game.exe.

$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$UcrtBin = "C:\msys64\ucrt64\bin"
$Exe = Join-Path $ProjectRoot "game.exe"
$Dist = Join-Path $ProjectRoot "dist\Pong-Game-Windows"

if (-not (Test-Path $Exe)) {
    throw "game.exe not found. Build the game first (Ctrl+Shift+B)."
}
if (-not (Test-Path $UcrtBin)) {
    throw "UCRT64 bin folder not found at $UcrtBin. Update package.ps1 for your MSYS2 location."
}

# Start with a clean distribution folder.
if (Test-Path $Dist) {
    Remove-Item $Dist -Recurse -Force
}
New-Item -ItemType Directory -Path $Dist -Force | Out-Null

# Copy the game executable.
Copy-Item $Exe $Dist

# Raylib runtime DLL.
$RequiredDlls = @(
    "libraylib.dll",
    "glfw3.dll"
)

# Common MinGW/UCRT runtime DLLs. Copy if present; not all builds need all of them.
$OptionalDlls = @(
    "libgcc_s_seh-1.dll",
    "libstdc++-6.dll",
    "libwinpthread-1.dll",
    "libssp-0.dll",
    "libatomic-1.dll"
)

foreach ($dll in $RequiredDlls) {
    $source = Join-Path $UcrtBin $dll
    if (-not (Test-Path $source)) {
        throw "Required runtime DLL not found: $source. Check your Raylib/MSYS2 installation."
    }
    Copy-Item $source $Dist
}

foreach ($dll in $OptionalDlls) {
    $source = Join-Path $UcrtBin $dll
    if (Test-Path $source) {
        Copy-Item $source $Dist
    }
}

@"
Pong Game - Windows x64

1. Extract the entire ZIP folder.
2. Keep game.exe and all DLL files together.
3. Double-click game.exe.

Requirements:
- 64-bit Windows 10 or Windows 11.
- Do not move game.exe away from the DLL files.
- No Raylib, MSYS2, or C++ compiler installation is required.

If Windows SmartScreen displays a warning, only run the game if you trust its source.
"@ | Set-Content (Join-Path $Dist "README.txt") -Encoding UTF8

$Zip = Join-Path $ProjectRoot "Pong-Game-Windows.zip"
if (Test-Path $Zip) {
    Remove-Item $Zip -Force
}
Compress-Archive -Path (Join-Path $Dist "*") -DestinationPath $Zip -Force

Write-Host ""
Write-Host "Package created:" -ForegroundColor Green
Write-Host $Zip
Write-Host "Upload this ZIP to GitHub Releases. Test it on another Windows PC before sharing."
