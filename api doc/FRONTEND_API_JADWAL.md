# API Documentation: Admin Jadwal Management

## Overview

Dokumentasi API untuk manajemen jadwal kuliah oleh admin. Jadwal menentukan kapan dan di mana pertemuan kelas dilaksanakan.

> [!IMPORTANT]
> **Update Terbaru:** Sekarang jadwal menggunakan `ruangan_id` (dari dropdown) bukan teks bebas.
> Lihat [FRONTEND_API_RUANGAN.md](./FRONTEND_API_RUANGAN.md) untuk detail integrasi.

---

## Admin Endpoints

### Base URL: `/api/v1/jadwal`

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET | `/jadwal` | **List semua jadwal** |
| POST | `/jadwal` | Buat jadwal baru |
| GET | `/jadwal/kelas/:kelas_id` | Lihat jadwal kelas |
| PUT | `/jadwal/:id` | Update jadwal |
| DELETE | `/jadwal/:id` | Hapus jadwal |

---

## 1. Get All Jadwal (NEW!)

```http
GET /api/v1/jadwal
```

**Query Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `tahun_akademik_id` | int | ❌ | Filter by tahun akademik aktif |
| `hari` | string | ❌ | Filter by hari (Senin, Selasa, dst) |

**Example Request:**
```
GET /api/v1/jadwal?tahun_akademik_id=1&hari=Senin
```

**Response (200):**
```json
{
  "message": "Daftar jadwal berhasil diambil",
  "data": [
    {
      "jadwal_id": 10,
      "kelas_id": 5,
      "nama_kelas": "A",
      "mata_kuliah": "Pemrograman Web",
      "kode_mk": "IF101",
      "sks": 3,
      "dosen": "Dr. John Doe",
      "hari": "Senin",
      "jam_mulai": "08:00",
      "jam_selesai": "10:00",
      "ruangan": "Lab Komputer 1",
      "tahun_akademik": "2025/2026 Ganjil"
    }
  ],
  "count": 1
}
```

---

## 2. Create Jadwal

```http
POST /api/v1/jadwal
```

**Request Body (Recommended):**
```json
{
  "kelas_id": 5,
  "hari": "Senin",
  "jam_mulai": "08:00",
  "jam_selesai": "10:00",
  "ruangan_id": 1
}
```

> **Note:** Gunakan `ruangan_id` yang didapat dari `GET /api/v1/ruangan/available`.

**Field Validation:**
| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `kelas_id` | int | ✅ | ID kelas yang akan diatur jadwalnya |
| `hari` | string | ✅ | Senin, Selasa, Rabu, Kamis, Jumat, Sabtu, Minggu |
| `jam_mulai` | string | ✅ | Format `HH:mm` (24 jam) |
| `jam_selesai` | string | ✅ | Format `HH:mm` (24 jam) |
| `ruangan_id` | int | ✅ | ID Ruangan (Wajib untuk fitur anti-bentrok) |
| `ruangan` | string | ❌ | **DEPRECATED** (Legacy support only) |

**Workflow Cek Bentrok:**
Frontend disarankan mengecek bentrok sebelum submit: `POST /api/v1/ruangan/check-conflict`.
Lihat [FRONTEND_API_RUANGAN.md](./FRONTEND_API_RUANGAN.md).

**Success Response (201):**
```json
{
  "message": "Jadwal berhasil dibuat",
  "data": {
    "jadwal_id": 10,
    "kelas_id": 5,
    "nama_kelas": "A",
    "mata_kuliah": "Pemrograman Web",
    "kode_mk": "IF101",
    "sks": 3,
    "dosen": "Dr. John Doe",
    "hari": "Senin",
    "jam_mulai": "08:00",
    "jam_selesai": "10:00",
    "ruangan_id": 1,
    "ruangan": "Lab Komputer 1",
    "ruangan_kode": "LAB-1",
    "tahun_akademik": "2025/2026 Ganjil"
  }
}
```

**Error Response (400 - Conflict):**
```json
{
  "error": "ruangan sudah digunakan oleh Kelas B (Basis Data) pada Senin 08:00-10:00"
}
```

---

## 3. Get Jadwal by Kelas

```http
GET /api/v1/jadwal/kelas/:kelas_id
```

**Path Parameters:**
| Parameter | Type | Description |
|-----------|------|-------------|
| `kelas_id` | int | ID kelas |

**Response (200):**
```json
{
  "message": "Jadwal kelas berhasil diambil",
  "data": [
    {
      "jadwal_id": 10,
      "kelas_id": 5,
      "nama_kelas": "A",
      "mata_kuliah": "Pemrograman Web",
      "kode_mk": "IF101",
      "sks": 3,
      "dosen": "Dr. John Doe",
      "hari": "Senin",
      "jam_mulai": "08:00",
      "jam_selesai": "10:00",
      "ruangan_id": 1,
      "ruangan": "Lab Komputer 1",
      "ruangan_kode": "LAB-1",
      "tahun_akademik": "2025/2026 Ganjil"
    }
  ]
}
```

---

## 4. Update Jadwal

```http
PUT /api/v1/jadwal/:id
```

**Path Parameters:**
| Parameter | Type | Description |
|-----------|------|-------------|
| `id` | int | ID jadwal |

**Request Body:**
```json
{
  "hari": "Selasa",
  "jam_mulai": "10:00",
  "jam_selesai": "12:00",
  "ruangan_id": 2
}
```

**Success Response (200):**
```json
{
  "message": "Jadwal berhasil diupdate",
  "data": { ... }
}
```

---

## 5. Delete Jadwal

```http
DELETE /api/v1/jadwal/:id
```

**Path Parameters:**
| Parameter | Type | Description |
|-----------|------|-------------|
| `id` | int | ID jadwal |

**Success Response (200):**
```json
{
  "message": "Jadwal berhasil dihapus"
}
```

---

## Hubungan Jadwal dan Pertemuan

```
┌─────────────────────────────────────────────────────────────┐
│                         JADWAL                              │
│  (Template mingguan: Senin 08:00-10:00 di Lab 1)           │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      PERTEMUAN (Auto)                       │
│  Pertemuan ke-1: 2026-01-06 08:00 (Senin)                  │
│  Pertemuan ke-2: 2026-01-13 08:00 (Senin)                  │
│  Pertemuan ke-3: 2026-01-20 08:00 (Senin)                  │
│  ...                                                        │
└─────────────────────────────────────────────────────────────┘
```

> **Note:** Pertemuan dibuat otomatis oleh sistem berdasarkan jadwal. 
> Admin hanya perlu membuat jadwal sekali, pertemuan akan otomatis terjadi setiap minggunya.

---

## Contoh Workflow UI Admin

### 1. Buat Jadwal untuk Kelas Baru

```
1. Pilih Kelas dari dropdown
2. Isi form:
   - Hari: [Dropdown pilihan hari]
   - Jam Mulai: [Time picker]
   - Jam Selesai: [Time picker]
   - Ruangan: [Text input]
3. Submit → POST /jadwal
```

### 2. Edit Jadwal (Pindah Ruangan)

```
1. Tampilkan list jadwal: GET /jadwal/kelas/:id
2. Klik edit pada jadwal
3. Ubah ruangan
4. Submit → PUT /jadwal/:id
```

### 3. Hapus Jadwal

```
1. Tampilkan list jadwal
2. Klik delete → Confirm dialog
3. Submit → DELETE /jadwal/:id
```

---

## Hari Valid (Indonesia)

```javascript
const HARI_OPTIONS = [
  "Senin",
  "Selasa", 
  "Rabu",
  "Kamis",
  "Jumat",
  "Sabtu",
  "Minggu"
];
```

---

## Authorization

- Header: `Authorization: Bearer <token>`
- Role: `admin`

---

## Error Responses

| Status | Contoh Error |
|--------|--------------|
| 400 | `{"error": "Invalid Class ID"}` |
| 400 | `{"error": "Key: 'CreateJadwalRequest.Hari' Error:Field validation for 'Hari' failed on the 'required' tag"}` |
| 500 | `{"error": "Gagal mengambil jadwal"}` |
