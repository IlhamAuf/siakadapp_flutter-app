# 📚 Dokumentasi API Absensi - SIAKAD

> **Versi:** Terbaru (Januari 2026)  
> **Base URL:** `https://siakad.yusufsoftware.my.id/api/v1`

---

## 🔴 BREAKING CHANGE - Perbaikan Endpoint

### Masalah yang Ditemukan

Frontend mengirim request ke endpoint yang tidak ada:

```
❌ POST /api/v1/absensi        → 404 Not Found
✅ POST /api/v1/my/absensi     → Endpoint yang benar
```

### Alasan Perubahan

Endpoint absensi mahasiswa berada di grup `/my/` karena:
1. Menggunakan context mahasiswa dari JWT token
2. Memastikan hanya mahasiswa yang bisa submit absensi sendiri
3. Konsisten dengan endpoint lain untuk mahasiswa (`/my/krs`, `/my/nilai`, dll)

---

## � FIX: Exclude Pertemuan yang Sudah Diabsen

### Masalah Sebelumnya

`GET /my/pertemuan/available` mengembalikan **semua** pertemuan ongoing, termasuk yang sudah diabsen oleh mahasiswa.

### Solusi

Query di `pertemuan_repository.go` sekarang menggunakan `NOT EXISTS` untuk filter:

```sql
-- Exclude pertemuan yang sudah diabsen
NOT EXISTS (
    SELECT 1 FROM absensi a 
    WHERE a.pertemuan_id = pertemuan.pertemuan_id 
    AND a.krs_id = krs.krs_id
)
```

### Hasil

✅ Frontend hanya menerima pertemuan yang **belum diabsen**  
✅ Tidak perlu filter lagi di frontend  
✅ `pertemuan_ke` ditentukan oleh dosen saat memulai kelas

---

## �📖 Daftar Endpoint Absensi

### Endpoint untuk Mahasiswa (`/my/...`)

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| `POST` | `/my/absensi` | Submit absensi kehadiran |
| `GET` | `/my/absensi/stats` | Statistik kehadiran saya |
| `GET` | `/my/absensi/krs/:krs_id` | Riwayat absensi per KRS |
| `GET` | `/my/absensi/next` | Pertemuan selanjutnya |
| `GET` | `/my/pertemuan/available` | Daftar pertemuan yang bisa diabsen |

### Endpoint untuk Dosen (`/dosen/...`)

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| `GET` | `/dosen/absensi/krs/:krs_id` | Lihat absensi mahasiswa per KRS |
| `GET` | `/dosen/absensi/kelas/:kelas_id/pertemuan/:pertemuan_ke` | Daftar hadir per pertemuan |
| `PUT` | `/dosen/absensi/:id` | Update status kehadiran |
| `DELETE` | `/dosen/absensi/:id` | Hapus record absensi |

---

## 🎯 Detail Endpoint Utama

### 1. Submit Absensi Mahasiswa

**Endpoint:** `POST /my/absensi`  
**Content-Type:** `multipart/form-data`  
**Authorization:** Bearer Token (role: mahasiswa)

#### Request Body (Form Data)

| Field | Type | Required | Keterangan |
|-------|------|:--------:|------------|
| `pertemuan_id` | integer | ✅ | ID pertemuan dari `/my/pertemuan/available` |
| `status_kehadiran` | string | ✅ | `Hadir`, `Izin`, `Sakit`, `Alpha` |
| `latitude` | float | ❌ | Koordinat GPS (untuk geofencing) |
| `longitude` | float | ❌ | Koordinat GPS (untuk geofencing) |
| `akurasi_lokasi` | float | ❌ | Akurasi GPS dalam meter |
| `catatan` | string | ❌ | Catatan tambahan |
| `foto` | file | ❌ | Foto selfie (JPG/PNG, max 5MB) |

#### Contoh Request (Dart/Flutter)

```dart
final formData = FormData.fromMap({
  'pertemuan_id': 15,
  'status_kehadiran': 'Hadir',
  'latitude': -7.4575,
  'longitude': 109.2988,
  'foto': await MultipartFile.fromFile(imagePath, filename: 'absensi.jpg'),
});

final response = await dio.post(
  '/my/absensi',  // ✅ BENAR: pakai prefix /my/
  data: formData,
  options: Options(
    contentType: 'multipart/form-data',
    headers: {'Authorization': 'Bearer $token'},
  ),
);
```

#### Response Sukses (201 Created)

```json
{
  "status": "success",
  "data": {
    "absensi_id": 123,
    "krs_id": 45,
    "pertemuan_ke": 5,
    "tanggal": "2026-01-27",
    "status_kehadiran": "Hadir",
    "waktu_absen": "2026-01-27T09:30:00+07:00",
    "latitude": -7.4575,
    "longitude": 109.2988,
    "foto_url": "/uploads/absensi/2026/01/abc123.jpg",
    "created_at": "2026-01-27T09:30:00+07:00"
  }
}
```

#### Kemungkinan Error

| Status | Message | Penyebab |
|--------|---------|----------|
| 400 | "pertemuan tidak ditemukan" | `pertemuan_id` tidak valid |
| 400 | "pertemuan tidak sedang berlangsung" | Status pertemuan bukan "Ongoing" |
| 400 | "waktu absensi sudah ditutup" | Melewati batas waktu absen |
| 400 | "anda tidak terdaftar di kelas ini" | Mahasiswa tidak punya KRS untuk kelas tersebut |
| 400 | "anda sudah absen untuk pertemuan ke-X" | Duplikasi absensi |
| 400 | "Anda berada di luar area kampus" | Geofencing gagal |
| 401 | "Unauthorized" | Token tidak valid |
| 403 | "Hanya mahasiswa yang bisa absen" | Role bukan mahasiswa |
| 404 | Not Found | **Endpoint salah** (bukan `/my/absensi`) |

---

### 2. Get Pertemuan Available

**Endpoint:** `GET /my/pertemuan/available`  
**Authorization:** Bearer Token (role: mahasiswa)

> **Penting:** Gunakan endpoint ini untuk mendapatkan `pertemuan_id` yang valid sebelum submit absensi.

#### Response Sukses

```json
{
  "status": "success",
  "data": [
    {
      "pertemuan_id": 15,
      "kelas_id": 3,
      "kelas_nama": "Pemrograman Mobile A",
      "mata_kuliah": "Pemrograman Mobile",
      "dosen_nama": "Dr. John Doe",
      "pertemuan_ke": 5,
      "topik": "State Management Flutter",
      "status": "Ongoing",
      "waktu_mulai": "2026-01-27T08:00:00+07:00",
      "window_selesai": "2026-01-27T10:00:00+07:00"
    }
  ]
}
```

---

### 3. Get Statistik Absensi

**Endpoint:** `GET /my/absensi/stats`  
**Query Parameters:**
- `tahun_akademik_id` (optional): ID tahun akademik, default ke tahun aktif

#### Response Sukses

```json
{
  "status": "success",
  "data": {
    "mahasiswa_id": 1,
    "mahasiswa_nama": "John Student",
    "tahun_akademik_id": 5,
    "total_pertemuan": 50,
    "total_hadir": 45,
    "total_izin": 3,
    "total_sakit": 2,
    "total_alpha": 0,
    "persentase_hadir": 90.0
  }
}
```

---

## 🔒 Keamanan & Validasi

### Identifikasi Mahasiswa (Otomatis)

```mermaid
flowchart LR
    A[Request + JWT Token] --> B[Extract user_id]
    B --> C[Query mahasiswa table]
    C --> D[Get mahasiswa_id]
    D --> E[Simpan Absensi]
```

**Tidak perlu kirim `mahasiswa_id`!** Backend otomatis mendapatkannya dari JWT token.

### Geofencing

Absensi akan **ditolak** jika lokasi mahasiswa lebih dari **0.5 km** dari kampus:

| Lokasi | Latitude | Longitude |
|--------|----------|-----------|
| Kampus Utama | -7.4575 | 109.2988 |

### Validasi Waktu

- Pertemuan harus berstatus `Ongoing`
- Request harus dalam `window_selesai` yang ditentukan dosen

---

## 🔄 Alur Kerja Absensi

```mermaid
sequenceDiagram
    participant M as Mahasiswa
    participant FE as Flutter App
    participant BE as Backend API
    participant DB as Database

    M->>FE: Buka halaman absensi
    FE->>BE: GET /my/pertemuan/available
    BE->>DB: Query pertemuan ongoing
    DB-->>BE: List pertemuan
    BE-->>FE: Response pertemuan list
    FE-->>M: Tampilkan kelas yang bisa diabsen

    M->>FE: Tap "Absen Sekarang"
    FE->>FE: Ambil GPS + Foto
    FE->>BE: POST /my/absensi (form data)
    BE->>BE: Validate JWT → Get mahasiswa_id
    BE->>BE: Validate pertemuan status
    BE->>BE: Validate geofencing
    BE->>BE: Check duplikasi
    BE->>DB: INSERT absensi
    DB-->>BE: Success
    BE-->>FE: 201 Created
    FE-->>M: "Absensi berhasil!"
```

---

## ⚠️ Checklist untuk Frontend Developer

- [ ] Ubah endpoint dari `/absensi` menjadi `/my/absensi`
- [ ] Pastikan pakai `pertemuan_id` (bukan `krs_id` + `pertemuan_ke`)
- [ ] Ambil `pertemuan_id` dari `GET /my/pertemuan/available`
- [ ] Kirim `Content-Type: multipart/form-data`
- [ ] Sertakan JWT token di header `Authorization: Bearer {token}`
- [ ] Handle error 400/401/403/404 dengan pesan yang user-friendly

---

## 📁 File Terkait di Backend

| File | Fungsi |
|------|--------|
| `routes/routes.go:379` | Route definition |
| `controllers/absensi_controller.go` | Request handling |
| `services/absensi_service.go` | Business logic |
| `dto/absensi_dto.go` | Request/Response models |
| `repositories/absensi_repository.go` | Database operations |
