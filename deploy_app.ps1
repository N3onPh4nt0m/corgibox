# Script to deploy CorgiBox.exe with dependencies
# Run from project root directory

Write-Host "Deploying CorgiBox.exe with dependencies..." -ForegroundColor Green

# Paths
$buildDir = "build\Desktop_Qt_6_10_1_MinGW_64_bit-Release"
$deployDir = "deploy"

# Find windeployqt.exe
$windeployqt = $null
# Try common Qt installation paths
$qtPaths = @(
    "C:\Qt\6.10.1\mingw_64\bin\windeployqt.exe",
    "$env:QT_DIR\mingw_64\bin\windeployqt.exe",
    "$env:QTDIR\mingw_64\bin\windeployqt.exe"
)
foreach ($path in $qtPaths) {
    if (Test-Path $path) {
        $windeployqt = $path
        break
    }
}
# Try to find in PATH
if ($null -eq $windeployqt) {
    $windeployqt = Get-Command windeployqt.exe -ErrorAction SilentlyContinue
    if ($windeployqt) {
        $windeployqt = $windeployqt.Source
    }
}
if ($null -eq $windeployqt -or -not (Test-Path $windeployqt)) {
    Write-Host "ERROR: windeployqt.exe not found!" -ForegroundColor Red
    Write-Host "Please install Qt 6.10.1 or set QT_DIR environment variable" -ForegroundColor Yellow
    Write-Host "Or manually copy Qt DLLs to deploy directory" -ForegroundColor Yellow
    exit 1
}

# Create deploy directory
if (!(Test-Path $deployDir)) {
    New-Item -ItemType Directory -Path $deployDir | Out-Null
} else {
    # Clean deploy directory
    Remove-Item "$deployDir\*" -Recurse -Force
}

# Check and terminate corgibox processes
Write-Host "Checking for running corgibox processes..." -ForegroundColor Yellow
$corgiboxProcesses = Get-Process -Name "corgibox" -ErrorAction SilentlyContinue
if ($corgiboxProcesses) {
    Write-Host "Terminating corgibox processes..." -ForegroundColor Yellow
    $corgiboxProcesses | Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2
}

# Remove old file if locked
if (Test-Path "$deployDir\corgibox.exe") {
    Remove-Item "$deployDir\corgibox.exe" -Force -ErrorAction SilentlyContinue
}

# Copy main executable
Write-Host "Copying corgibox.exe..." -ForegroundColor Yellow
Copy-Item "$buildDir\corgibox.exe" $deployDir

# Copy corgibox_core.exe
Write-Host "Copying corgibox_core.exe..." -ForegroundColor Yellow
Copy-Item "deployment\windows64\corgibox_core.exe" $deployDir

# Run windeployqt to copy Qt dependencies
Write-Host "Copying Qt dependencies..." -ForegroundColor Yellow
& $windeployqt "$deployDir\corgibox.exe"

# Copy configuration files
if (Test-Path "$buildDir\config") {
    Write-Host "Copying configuration files..." -ForegroundColor Yellow
    Copy-Item "$buildDir\config" $deployDir -Recurse
}

# Copy additional files
Write-Host "Copying additional files..." -ForegroundColor Yellow
if (Test-Path "corgibox_version.txt") {
    Copy-Item "corgibox_version.txt" $deployDir
}

Write-Host "Deployment completed!" -ForegroundColor Green
Write-Host "CorgiBox.exe is ready to run from directory: $deployDir" -ForegroundColor Cyan
