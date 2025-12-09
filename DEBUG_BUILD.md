# Debug Build Configuration - SIAKAD App

## 📋 Ringkasan
Konfigurasi debug yang sudah dioptimasi untuk development yang lebih ringan dan cepat. File `.env` otomatis dibawa saat build/run.

## 🎯 Yang Sudah Dikonfigurasi

### 1. Build Configuration (build.gradle.kts)
```kotlin
debug {
    minifyEnabled = false       // Tidak minifikasi code
    shrinkResources = false     // Tidak kompres resources
    isDebuggable = true         // Enable debugging
}
```

### 2. Assets Configuration (pubspec.yaml)
```yaml
flutter:
  assets:
    - .env  # ✓ Sudah terdaftar, otomatis dibawa saat build
```

### 3. Environment Variables (.env)
```
BASE_URL=https://siakad.yusufsoftware.my.id/api/v1
API_TIMEOUT=30000
```

## 🚀 Cara Menggunakan

### Opsi 1: Menggunakan Script (Recommended)

#### Build Debug APK
```powershell
.\build-debug.ps1
```
Output: `build\app\outputs\flutter-apk\app-debug.apk`

#### Run Debug Mode (dengan Hot Reload)
```powershell
.\run-debug.ps1
```
- Hot reload: tekan `r`
- Hot restart: tekan `R`
- Quit: tekan `q`

### Opsi 2: Manual Flutter Commands

#### Run di Emulator/Device
```bash
flutter run --debug
```

#### Build Debug APK
```bash
flutter build apk --debug --no-shrink
```

#### Build dengan Split per ABI (APK lebih kecil)
```bash
flutter build apk --debug --split-per-abi
```

## 📦 Ukuran APK

| Build Type | Ukuran Estimasi |
|------------|-----------------|
| Debug (normal) | ~30-50 MB |
| Debug (split-per-abi) | ~15-20 MB per ABI |
| Release | ~15-25 MB |

## ✅ Keunggulan Debug Build Ini

1. **Lebih Ringan**: Tidak ada minifikasi/obfuscation
2. **Faster Build**: Skip optimasi yang tidak perlu untuk debug
3. **Hot Reload**: Perubahan code langsung terlihat
4. **Easy Debugging**: Debuggable enabled, stack trace jelas
5. **.env Included**: Base URL dan config otomatis dibawa

## 🔧 Troubleshooting

### .env tidak terbaca?
```bash
# Pastikan .env ada di root project
ls .env

# Jika belum ada, copy dari example
cp .env.example .env
```

### Build gagal?
```bash
# Clean dulu
flutter clean

# Get packages lagi
flutter pub get

# Build lagi
flutter build apk --debug
```

### Perlu log verbose?
```bash
flutter run --debug --verbose
```

## 📝 Notes

- **Debug Build** = Untuk development & testing
- **Release Build** = Untuk production/publish
- File `.env` **selalu dibawa** karena terdaftar di `pubspec.yaml`
- Tidak perlu copy `.env` manual ke build folder

## 🎯 Next Steps

Jika mau deploy ke production, gunakan:
```bash
flutter build apk --release
```

Tapi untuk debug sehari-hari, gunakan script yang sudah disediakan! 🚀
