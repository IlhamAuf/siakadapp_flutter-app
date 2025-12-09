# Quick Debug Script - SIAKAD App
# Menjalankan app dalam mode debug dengan hot reload

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   SIAKAD App - Quick Debug" -ForegroundColor Cyan  
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check .env file
Write-Host "[1/3] Checking .env file..." -ForegroundColor Yellow
if (Test-Path ".env") {
    Write-Host "      OK - .env file found!" -ForegroundColor Green
    Write-Host ""
    Get-Content ".env" | ForEach-Object {
        if ($_ -ne "") {
            Write-Host "      $_" -ForegroundColor Gray
        }
    }
    Write-Host ""
} else {
    Write-Host "      ERROR - .env file not found!" -ForegroundColor Red
    Write-Host "      Copy .env.example to .env first" -ForegroundColor Yellow
    Write-Host ""
    exit 1
}

# Check devices
Write-Host "[2/3] Checking connected devices..." -ForegroundColor Yellow
flutter devices

Write-Host ""
Write-Host "[3/3] Starting app in debug mode..." -ForegroundColor Yellow
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Hot Reload Commands:" -ForegroundColor White
Write-Host "  - Press 'r' to hot reload" -ForegroundColor Gray
Write-Host "  - Press 'R' to hot restart" -ForegroundColor Gray
Write-Host "  - Press 'q' to quit" -ForegroundColor Gray
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Run in debug mode
flutter run
