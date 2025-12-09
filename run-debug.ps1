#!/usr/bin/env pwsh
# Script untuk run debug mode dengan hot reload
# File .env otomatis dibawa karena sudah terdaftar di pubspec.yaml

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Running SIAKAD App in Debug Mode" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Checking .env file..." -ForegroundColor Yellow
if (Test-Path ".env") {
    Write-Host "✓ .env file found!" -ForegroundColor Green
    Get-Content ".env" | ForEach-Object {
        Write-Host "  $_" -ForegroundColor Gray
    }
} else {
    Write-Host "✗ Warning: .env file not found!" -ForegroundColor Red
    Write-Host "  Copy .env.example to .env and configure it" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Starting app in debug mode..." -ForegroundColor Yellow
Write-Host "Hot reload: r | Hot restart: R | Quit: q" -ForegroundColor Cyan
Write-Host ""

# Run in debug mode (default)
# --verbose untuk debugging (opsional, uncomment jika perlu)
flutter run --debug

# Alternatif dengan verbose logging:
# flutter run --debug --verbose
