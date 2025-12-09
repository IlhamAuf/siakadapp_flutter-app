# Build APK Android Debug - SIAKAD App
# APK yang ringan untuk debugging dengan .env included

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  Building Android Debug APK" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Check .env
Write-Host "[1/2] Checking .env file..." -ForegroundColor Yellow
if (Test-Path ".env") {
    Write-Host "      OK - .env file will be included" -ForegroundColor Green
    Get-Content ".env" | ForEach-Object {
        if ($_ -ne "") {
            Write-Host "      $_" -ForegroundColor Gray
        }
    }
} else {
    Write-Host "      WARNING - .env not found!" -ForegroundColor Red
    Write-Host "      APK will be built without environment config" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[2/2] Building APK..." -ForegroundColor Yellow
Write-Host "      Mode: Debug (lightweight)" -ForegroundColor Gray
Write-Host "      Platform: Android" -ForegroundColor Gray
Write-Host ""

# Build debug APK
flutter build apk --debug

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host "  Build Success!" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "APK Location:" -ForegroundColor Cyan
    Write-Host "build\app\outputs\flutter-apk\app-debug.apk" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To install on connected device:" -ForegroundColor Cyan
    Write-Host "adb install build\app\outputs\flutter-apk\app-debug.apk" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Or use:" -ForegroundColor Cyan
    Write-Host "flutter install" -ForegroundColor Gray
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host "  Build Failed!" -ForegroundColor Red
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Try fixing with:" -ForegroundColor Yellow
    Write-Host "flutter clean" -ForegroundColor Gray
    Write-Host "flutter pub get" -ForegroundColor Gray
    Write-Host "Then run this script again" -ForegroundColor Gray
    Write-Host ""
}
