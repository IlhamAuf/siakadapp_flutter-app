# 🚀 Quick Debug Guide - SIAKAD App

## ✅ Yang Penting untuk Debug

File `.env` sudah otomatis dibawa! (terdaftar di `pubspec.yaml`)

```
BASE_URL=https://siakad.yusufsoftware.my.id/api/v1
API_TIMEOUT=30000
```

## 📱 Cara Tercepat untuk Debug

### 1. **Run Langsung di Device/Emulator (RECOMMENDED)**

```bash
# Cek device yang terhubung
flutter devices

# Run dalam mode debug (hot reload enabled!)
flutter run

# Atau flutter run -d <device_id>
```

**Keunggulan:**
- ✅ Hot Reload (tekan `r`) - perubahan code langsung terlihat
- ✅ Hot Restart (tekan `R`) - restart app cepat
- ✅ Debugging Console - lihat log realtime
- ✅ Lebih cepat daripada build APK
- ✅ .env otomatis dibawa

**Kontrol saat running:**
- `r` - Hot reload (refresh)
- `R` - Hot restart (restart app)
- `o` - Platform override
- `v` - Open DevTools
- `q` - Quit

### 2. **Build APK Debug (jika perlu install manual)**

```bash
flutter build apk --debug
```

Output: `build\app\outputs\flutter-apk\app-debug.apk`

**Kapan pakai ini:**
- Mau install manual di device lain
- Test tanpa USB debugging
- Share APK untuk testing

## 🎯 Workflow Debug Yang Efisien

```bash
# 1. Connect device/emulator
flutter devices

# 2. Run app
flutter run

# 3. Edit code di VSCode/Android Studio

# 4. Tekan 'r' untuk hot reload (instant!)

# 5. Lihat perubahan langsung di app
```

## 🔍 Troubleshooting

### `.env` tidak terbaca?
```bash
# Cek isi .env
type .env

# Pastikan isi nya correct
BASE_URL=https://siakad.yusufsoftware.my.id/api/v1
API_TIMEOUT=30000
```

### Device tidak detect?
```bash
# USB Debugging must be enabled!
adb devices

# Restart adb jika perlu
adb kill-server
adb start-server
```

### Build error?
```bash
# Clean dulu
flutter clean

# Get packages
flutter pub get

# Run lagi
flutter run
```

### Butuh log verbose?
```bash
flutter run -v
```

## 📊 Perbandingan

| Method | Speed | Hot Reload | File .env | Use Case |
|--------|-------|------------|-----------|----------|
| `flutter run` | ⚡⚡⚡ Super fast | ✅ Yes | ✅ Yes | Development |
| `flutter build apk --debug` | 🐢 Slower | ❌ No | ✅ Yes | Manual install |
| `flutter build apk --release` | 🐢🐢 Slowest | ❌ No | ✅ Yes | Production |

## 💡 Tips Pro

1. **Selalu pakai `flutter run` untuk development**
   - Jauh lebih cepat
   - Hot reload = hemat waktu
   - Instant debugging

2. **Build APK hanya untuk:**
   - Test di device lain (tanpa cable)
   - Share ke tester
   - Deployment

3. **VSCode/Android Studio Integration:**
   - Tekan F5 untuk run & debug
   - Set breakpoints
   - Inspect variables
   - View widget tree

## 🎨 Debug Tools

```bash
# Run dengan DevTools
flutter run --devtools

# Performance overlay
flutter run --profile

# Observatory
flutter run --observatory-port=8888
```

## ✨ Quick Commands

```bash
# Run debug
flutter run

# Run dengan device specific
flutter run -d chrome        # Web
flutter run -d windows       # Windows
flutter run -d emulator-5554 # Android Emulator

# Build debug APK
flutter build apk --debug

# Install APK ke device
flutter install

# Clear cache
flutter clean
flutter pub get
```

---

## 🎯 KESIMPULAN

**Untuk debugging sehari-hari:**
```bash
flutter run
```

Itu aja! Simpel, cepat, .env otomatis dibawa, hot reload enabled. 🚀

**Build APK debug hanya jika:**
- Mau install manual
- Share untuk testing
- Tidak punya cable/emulator
