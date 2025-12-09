# 🎓 SIAKAD Flutter App - Debug Setup

## 📋 Overview

Aplikasi SIAKAD (Sistem Informasi Akademik) berbasis Flutter dengan konfigurasi debug yang sudah dioptimalkan untuk development yang cepat dan ringan.

## ✅ Prerequisites

- ✅ Flutter SDK installed
- ✅ Android Studio / VSCode
- ✅ Android device/emulator atau Windows untuk testing
- ✅ File `.env` dengan konfigurasi BASE_URL

## 🔧 Setup Awal

### 1. Environment Configuration

File `.env` sudah tersedia di root project:

```env
BASE_URL=https://siakad.yusufsoftware.my.id/api/v1
API_TIMEOUT=30000
```

**File ini otomatis dibawa saat build/run** karena sudah terdaftar di `pubspec.yaml`:

```yaml
flutter:
  assets:
    - .env
```

### 2. Install Dependencies

```bash
flutter pub get
```

## 🚀 Menjalankan Aplikasi (Debug Mode)

### Metode 1: Script Otomatis (RECOMMENDED) ⭐

```powershell
.\debug.ps1
```

Script ini akan:
1. ✅ Cek keberadaan file `.env`
2. ✅ Tampilkan devices yang tersedia
3. ✅ Run app dengan hot reload enabled

### Metode 2: Manual Flutter Command

```bash
# Lihat devices yang tersedia
flutter devices

# Run di device default
flutter run

# Run di device tertentu
flutter run -d windows
flutter run -d emulator-5554
```

## 🎯 Development Workflow

```
┌─────────────────────────────────────┐
│  1. Jalankan: .\debug.ps1           │
│  2. Edit code di editor             │
│  3. Tekan 'r' untuk hot reload      │
│  4. Lihat perubahan instant! ⚡     │
└─────────────────────────────────────┘
```

### Hot Reload Commands

Saat app running, Anda bisa:

| Key | Action | Description |
|-----|--------|-------------|
| `r` | **Hot Reload** | Update UI tanpa restart |
| `R` | **Hot Restart** | Restart app dari awal |
| `o` | **Platform Override** | Toggle platform |
| `v` | **DevTools** | Open debugging tools |
| `q` | **Quit** | Stop app |

## 📦 Build APK Debug (Opsional)

Jika Anda perlu APK file untuk install manual:

```bash
# Build APK debug
flutter build apk --debug

# Lokasi output:
# build\app\outputs\flutter-apk\app-debug.apk
```

**Catatan:** Untuk debugging sehari-hari, **lebih baik pakai `flutter run`** karena:
- ⚡ Jauh lebih cepat
- 🔥 Hot reload enabled
- 🐛 Direct debugging
- 📊 Real-time logs

## 📁 File Penting

| File | Deskripsi |
|------|-----------|
| `.env` | Environment variables (BASE_URL, etc) |
| `debug.ps1` | Script untuk quick debug |
| `build-debug.ps1` | Script untuk build APK debug |
| `run-debug.ps1` | Script alternatif run debug |
| `QUICK_DEBUG.md` | Panduan debug lengkap |
| `DEBUG_BUILD.md` | Panduan build APK |

## 🔍 Troubleshooting

### Problem: .env tidak terbaca

**Solution:**
```bash
# Verifikasi .env exists
type .env

# Pastikan format nya benar (no quotes)
BASE_URL=https://siakad.yusufsoftware.my.id/api/v1
API_TIMEOUT=30000
```

### Problem: Device tidak terdeteksi

**Solution Android:**
```bash
# Enable USB Debugging di device
# Settings > Developer Options > USB Debugging

# Check via ADB
adb devices

# Restart ADB jika perlu
adb kill-server
adb start-server
```

**Solution Windows:**
```bash
# Windows app bisa langsung run
flutter run -d windows
```

### Problem: Build error / Dependencies issue

**Solution:**
```bash
# Clean build cache
flutter clean

# Re-download packages
flutter pub get

# Verify Flutter installation
flutter doctor

# Run again
flutter run
```

### Problem: Gradle build failed

**Solution:**
```bash
# Untuk debug, tidak perlu build APK
# Langsung run saja:
flutter run

# Ini akan install dan run langsung ke device
# tanpa perlu build APK terpisah
```

## 🎨 Debug Features

### 1. Debug Console

Semua log dari app akan muncul di terminal:

```dart
print('Debug: ${response.data}');
debugPrint('Widget built');
```

### 2. Hot Reload ⚡

Edit code → Save → Tekan `r` → Lihat perubahan instant!

```dart
// Edit widget
Text('Hello World')
// Save file, tekan 'r'
Text('Hello SIAKAD!')  // Langsung berubah!
```

### 3. DevTools

```bash
# Run dengan DevTools
flutter run --devtools

# Atau tekan 'v' saat app running
```

DevTools features:
- 🔍 Widget Inspector
- 📊 Performance Monitor
- 🐛 Debugger
- 📱 Network Inspector
- 💾 Memory Profiler

## 🌐 Environment URLs

| Environment | BASE_URL |
|-------------|----------|
| Production | `https://siakad.yusufsoftware.my.id/api/v1` |
| Development | (configure in `.env`) |

## 📱 Supported Platforms

- ✅ Android (Phone/Tablet)
- ✅ Windows (Desktop)
- ⚠️ iOS (requires macOS)
- ⚠️ Web (configure separately)

## 💡 Best Practices

1. **Always use `flutter run` for daily development**
   - Faster iteration
   - Hot reload
   - Instant debugging

2. **Build APK only when needed**
   - For manual installation
   - For sharing with testers
   - For deployment testing

3. **Keep .env secure**
   - Don't commit sensitive data
   - Use `.env.example` for template
   - Add `.env` to `.gitignore` (already done)

4. **Use hot reload wisely**
   - `r` for UI changes (fast)
   - `R` for state reset (slower)
   - Restart app if hot reload fails

## 📝 Quick Commands Cheat Sheet

```bash
# Development
flutter run                    # Run debug mode
flutter run -d windows         # Run on Windows
flutter run -v                 # Verbose logging

# Maintenance
flutter clean                  # Clear cache
flutter pub get                # Install dependencies
flutter doctor                 # Check installation

# Build (optional)
flutter build apk --debug      # Build debug APK
flutter build apk --release    # Build release APK

# Utilities
flutter devices                # List devices
flutter emulators              # List emulators
flutter logs                   # View device logs
```

## 🎯 Summary

**Untuk debugging:**
```bash
.\debug.ps1
```

atau

```bash
flutter run
```

**Itu aja!** File `.env` otomatis dibawa, hot reload enabled, log realtime visible. Developer-friendly! 🚀

---

**Need help?** Check:
- `QUICK_DEBUG.md` - Quick reference guide
- `DEBUG_BUILD.md` - APK build guide  
- [Flutter Documentation](https://flutter.dev/docs)

**Happy Coding!** 💻✨
