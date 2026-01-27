# Dokumentasi API Validasi Absensi oleh Dosen

## Deskripsi Fitur

Fitur ini memungkinkan dosen untuk melakukan validasi ulang terhadap absensi yang sudah dilakukan oleh mahasiswa. Dosen dapat memberikan tanda:
- **Centang (✓)** → Absensi valid/sesuai
- **Silang (✗)** → Absensi tidak valid, otomatis menjadi **Alpha**

### Alur Bisnis

```
                    ┌──────────────────────────┐
                    │  Mahasiswa Absen Online  │
                    │  (foto + GPS + waktu)    │
                    └───────────┬──────────────┘
                                │
                                ▼
                    ┌──────────────────────────┐
                    │  Status: is_validated=   │
                    │  false (belum divalidasi)│
                    └───────────┬──────────────┘
                                │
                    ┌───────────┴───────────┐
                    │                       │
                    ▼                       ▼
        ┌───────────────────┐   ┌───────────────────┐
        │ Dosen TIDAK       │   │ Dosen Validasi    │
        │ melakukan validasi│   │ absensi           │
        └─────────┬─────────┘   └─────────┬─────────┘
                  │                       │
                  ▼                       │
        ┌───────────────────┐   ┌─────────┴─────────┐
        │ Absensi dianggap  │   │                   │
        │ VALID (default)   │   ▼                   ▼
        └───────────────────┘   ┌──────────┐  ┌──────────┐
                                │ Centang  │  │  Silang  │
                                │ is_valid │  │ is_valid │
                                │  = true  │  │  = false │
                                └────┬─────┘  └────┬─────┘
                                     │             │
                                     ▼             ▼
                              ┌───────────┐ ┌─────────────┐
                              │ Status    │ │ Status Auto │
                              │ tetap     │ │ jadi ALPHA  │
                              └───────────┘ └─────────────┘
```

---

## Database Schema

### Kolom Baru pada Tabel `absensi`

| Kolom | Tipe | Default | Deskripsi |
|-------|------|---------|-----------|
| `is_validated` | BOOLEAN | false | Apakah sudah divalidasi dosen |
| `validation_status` | VARCHAR(20) | NULL | 'Valid' atau 'Invalid' |
| `validated_by_dosen_id` | BIGINT | NULL | FK ke tabel dosen |
| `validated_at` | TIMESTAMP | NULL | Waktu validasi |

### Migration

```sql
-- File: database/migrations/010_add_validation_columns.sql

ALTER TABLE absensi
ADD COLUMN IF NOT EXISTS is_validated BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN IF NOT EXISTS validation_status VARCHAR(20),
ADD COLUMN IF NOT EXISTS validated_by_dosen_id BIGINT,
ADD COLUMN IF NOT EXISTS validated_at TIMESTAMP;

-- Foreign Key
ALTER TABLE absensi 
ADD CONSTRAINT fk_absensi_validated_by_dosen 
FOREIGN KEY (validated_by_dosen_id) REFERENCES dosen(dosen_id);

-- Check Constraint
ALTER TABLE absensi 
ADD CONSTRAINT chk_validation_status 
CHECK (validation_status IS NULL OR validation_status IN ('Valid', 'Invalid'));
```

---

## API Endpoints

### 1. Lihat Daftar Absensi per Pertemuan

Melihat semua absensi dalam satu pertemuan beserta status validasinya.

**Endpoint:**
```
GET /api/v1/dosen/absensi/pertemuan/{pertemuan_id}
```

**Headers:**
```
Authorization: Bearer <token>
```

**Response Success (200):**
```json
{
  "status": "success",
  "data": [
    {
      "absensi_id": 1,
      "krs_id": 101,
      "pertemuan_ke": 3,
      "tanggal": "2026-01-27",
      "status_kehadiran": "Hadir",
      "waktu_absen": "2026-01-27T08:15:00Z",
      "latitude": -7.302550,
      "longitude": 109.457512,
      "akurasi_lokasi": 15.5,
      "foto_url": "/uploads/absensi/20260127_101_1.jpg",
      "is_validated": false,
      "validation_status": null,
      "validated_by_nama": null,
      "mahasiswa_nama": "Ahmad Fauzi",
      "mata_kuliah_nama": "Pemrograman Web"
    },
    {
      "absensi_id": 2,
      "krs_id": 102,
      "pertemuan_ke": 3,
      "tanggal": "2026-01-27",
      "status_kehadiran": "Alpha",
      "waktu_absen": "2026-01-27T08:20:00Z",
      "is_validated": true,
      "validation_status": "Invalid",
      "validated_by_nama": "Dr. Budi Santoso",
      "mahasiswa_nama": "Dewi Lestari"
    }
  ]
}
```

---

### 2. Validasi Single Absensi

Memvalidasi satu absensi mahasiswa.

**Endpoint:**
```
PUT /api/v1/dosen/absensi/{absensi_id}/validate
```

**Headers:**
```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**
```json
{
  "is_valid": true,
  "catatan": "Foto dan lokasi sesuai"
}
```

| Field | Tipe | Wajib | Deskripsi |
|-------|------|-------|-----------|
| `is_valid` | boolean | Ya | `true` = valid (centang), `false` = invalid (silang/alfa) |
| `catatan` | string | Tidak | Catatan dari dosen |

**Response Success (200):**
```json
{
  "status": "success",
  "message": "Absensi berhasil divalidasi sebagai valid"
}
```

**Response jika Invalid (200):**
```json
{
  "status": "success",
  "message": "Absensi berhasil divalidasi sebagai invalid (Alpha)"
}
```

**Response Error (400):**
```json
{
  "status": "error",
  "message": "absensi tidak ditemukan"
}
```

---

### 3. Bulk Validasi Absensi

Memvalidasi banyak absensi sekaligus dalam satu pertemuan.

**Endpoint:**
```
POST /api/v1/dosen/absensi/bulk-validate
```

**Headers:**
```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**
```json
{
  "pertemuan_id": 1,
  "validations": [
    { "absensi_id": 1, "is_valid": true },
    { "absensi_id": 2, "is_valid": true },
    { "absensi_id": 3, "is_valid": false },
    { "absensi_id": 4, "is_valid": true },
    { "absensi_id": 5, "is_valid": false }
  ]
}
```

| Field | Tipe | Wajib | Deskripsi |
|-------|------|-------|-----------|
| `pertemuan_id` | integer | Ya | ID pertemuan yang divalidasi |
| `validations` | array | Ya | Array validasi, minimal 1 item |
| `validations[].absensi_id` | integer | Ya | ID absensi yang divalidasi |
| `validations[].is_valid` | boolean | Ya | `true` = valid, `false` = invalid (alfa) |

**Response Success (200):**
```json
{
  "status": "success",
  "message": "Bulk validation berhasil",
  "data": {
    "total_processed": 5,
    "total_valid": 3,
    "total_invalid": 2
  }
}
```

**Response Error - Pertemuan Not Found (404):**
```json
{
  "status": "error",
  "message": "Pertemuan tidak ditemukan"
}
```

**Response Error - Unauthorized (403):**
```json
{
  "status": "error",
  "message": "Anda tidak mengajar kelas ini"
}
```

---

## Contoh Penggunaan (cURL)

### Login sebagai Dosen
```bash
curl -X POST http://localhost:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username": "dosen1", "password": "password123"}'
```

### Lihat Absensi Pertemuan
```bash
curl -X GET http://localhost:8080/api/v1/dosen/absensi/pertemuan/1 \
  -H "Authorization: Bearer <token>"
```

### Validasi Single - Valid (Centang)
```bash
curl -X PUT http://localhost:8080/api/v1/dosen/absensi/123/validate \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{"is_valid": true, "catatan": "OK"}'
```

### Validasi Single - Invalid (Silang → Alpha)
```bash
curl -X PUT http://localhost:8080/api/v1/dosen/absensi/124/validate \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{"is_valid": false, "catatan": "Foto tidak sesuai dengan mahasiswa"}'
```

### Bulk Validasi
```bash
curl -X POST http://localhost:8080/api/v1/dosen/absensi/bulk-validate \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{
    "pertemuan_id": 1,
    "validations": [
      {"absensi_id": 1, "is_valid": true},
      {"absensi_id": 2, "is_valid": true},
      {"absensi_id": 3, "is_valid": false}
    ]
  }'
```

---

## Authorization Rules

| Role | Akses |
|------|-------|
| **Admin** | Full access ke semua kelas |
| **Dosen** | Hanya kelas yang diajarnya |
| **Mahasiswa** | Tidak ada akses |

### Validasi Kepemilikan Kelas

Dosen hanya bisa memvalidasi absensi di kelas yang dia ajar. Sistem akan:
1. Mengambil `pertemuan_id` dari request
2. Mencari kelas dari pertemuan tersebut
3. Memverifikasi `kelas.dosen_id == logged_in_dosen_id`

---

## Error Codes

| HTTP Code | Message | Penyebab |
|-----------|---------|----------|
| 400 | Invalid absensi ID | ID absensi bukan angka valid |
| 400 | Invalid request | Request body tidak sesuai format |
| 401 | Unauthorized | Token tidak valid atau expired |
| 403 | Hanya dosen yang bisa memvalidasi | Role bukan dosen/admin |
| 403 | Anda tidak mengajar kelas ini | Dosen tidak mengajar kelas tersebut |
| 404 | absensi tidak ditemukan | Absensi ID tidak ada di database |
| 404 | Pertemuan tidak ditemukan | Pertemuan ID tidak ada |

---

## Files Modified

| File | Perubahan |
|------|-----------|
| `database/migrations/010_add_validation_columns.sql` | Migration baru |
| `models/models.go` | Tambah validation fields di Absensi struct |
| `dto/absensi_dto.go` | Tambah ValidateAbsensiRequest, BulkValidateAbsensiRequest |
| `repositories/absensi_repository.go` | Tambah FindByPertemuanID, ValidateAbsensi, BulkValidateAbsensi |
| `services/absensi_service.go` | Tambah ValidateAbsensi, BulkValidateAbsensi, GetAbsensiByPertemuan |
| `controllers/absensi_controller.go` | Tambah 3 handler baru |
| `routes/routes.go` | Tambah 3 route baru untuk dosen |

---

## Catatan Implementasi

1. **Default Behavior**: Jika dosen tidak melakukan validasi, absensi yang sudah ada dianggap valid (`is_validated = false` tapi status kehadiran tetap seperti yang di-submit mahasiswa).

2. **Auto Alpha**: Jika `is_valid = false`, sistem otomatis mengubah `status_kehadiran` menjadi "Alpha".

3. **Mahasiswa Tidak Absen**: Mahasiswa yang tidak absen sama sekali tetap tidak memiliki record di database (tidak ada entry, bukan Alpha). Frontend perlu menangani ini dengan menampilkan "Belum Absen" atau "Alpha" berdasarkan logika bisnis.

4. **Waktu Validasi**: Field `validated_at` diisi otomatis saat validasi dilakukan menggunakan `NOW()`.

---

## Changelog

| Versi | Tanggal | Perubahan |
|-------|---------|-----------|
| 1.0.0 | 2026-01-27 | Initial implementation |
