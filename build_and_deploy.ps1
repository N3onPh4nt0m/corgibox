# CorgiBox Build Script
# Run with: .\build_and_deploy.ps1

Write-Host "=== CorgiBox Build Script ===" -ForegroundColor Cyan
Write-Host "Note: This script has known issues with current codebase." -ForegroundColor Yellow
Write-Host "Use manual build process instead." -ForegroundColor Yellow
Write-Host ""

# Check if executable already exists
$deployDir = "deploy"
if (Test-Path "$deployDir\corgibox.exe") {
    Write-Host "Found existing build in $deployDir" -ForegroundColor Green
    Write-Host "Run: cd $deployDir; .\corgibox.exe" -ForegroundColor Cyan
    exit 0
}

Write-Host "ERROR: No existing build found." -ForegroundColor Red
Write-Host ""
Write-Host "Manual build steps:" -ForegroundColor Yellow
Write-Host "1. Open CorgiBox.pro in Qt Creator" -ForegroundColor White
Write-Host "2. Build -> Build Project" -ForegroundColor White
Write-Host "3. Run .\deploy_app.ps1 to deploy" -ForegroundColor White
Write-Host ""
Write-Host "Or use the working deploy from previous build." -ForegroundColor Cyan

exit 1
