#!/usr/bin/env pwsh
# Script untuk build debug APK yang ringan
# File .env otomatis dibawa karena sudah terdaftar di pubspec.yaml

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Building Debug APK untuk SIAKAD App" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Clean build cache untuk memastikan build yang fresh
Write-Host "Membersihkan build cache..." -ForegroundColor Yellow
flutter clean

Write-Host ""
Write-Host "Building debug APK..." -ForegroundColor Yellow
Write-Host "Note: File .env otomatis dibawa dari assets" -ForegroundColor Green
Write-Host ""

# Build debug APK
# --debug flag adalah default, tapi kita tulis eksplisit untuk klaritas
flutter build apk --debug

# Alternatif: Build dengan split-per-abi untuk APK lebih kecil
# flutter build apk --debug --split-per-abi

Write-Host ""
Write-Host "======================================" -ForegroundColor Green
Write-Host "Build Selesai!" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Green
Write-Host ""
Write-Host "Lokasi APK:" -ForegroundColor Cyan
Write-Host "build\app\outputs\flutter-apk\app-debug.apk" -ForegroundColor Yellow
Write-Host ""
Write-Host "Untuk install langsung ke device:" -ForegroundColor Cyan
Write-Host "flutter install" -ForegroundColor Yellow
