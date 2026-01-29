# API Documentation: Admin Pertemuan Management

## Overview

Perubahan pada API backend untuk manajemen pertemuan. Dokumen ini ditujukan untuk tim frontend.

---

## Breaking Changes

### ❌ Endpoint Dihapus untuk Dosen

Endpoint berikut **tidak lagi tersedia** untuk role `dosen`:

| Method | Endpoint | Status |
|--------|----------|--------|
| POST | `/api/v1/dosen/jadwal` | ❌ DIHAPUS |
| PUT | `/api/v1/dosen/jadwal/:id` | ❌ DIHAPUS |
| DELETE | `/api/v1/dosen/jadwal/:id` | ❌ DIHAPUS |

> **Note:** Endpoint `GET /api/v1/dosen/jadwal/kelas/:kelas_id` masih tersedia.

---

## New Admin Endpoints

### 1. List Semua Pertemuan

```http
GET /api/v1/pertemuan
```

**Query Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `kelas_id` | int | ❌ | Filter by kelas ID |
| `tahun_akademik_id` | int | ❌ | Filter by tahun akademik ID |

**Response:**
```json
{
  "message": "Daftar pertemuan berhasil diambil",
  "data": [
    {
      "pertemuan_id": 1,
      "pertemuan_ke": 1,
      "kelas_id": 5,
      "nama_kelas": "A",
      "mata_kuliah": "Pemrograman Web",
      "kode_mk": "IF101",
      "tanggal_pertemuan": "2026-01-28",
      "waktu_mulai": "2026-01-28T08:00:00+07:00",
      "waktu_selesai": "2026-01-28T10:00:00+07:00",
      "status": "Completed",
      "is_auto_started": true,
      "topik_materi": "Pengenalan HTML",
      "dosen_nama": "Dr. John Doe",
      "ruangan_id": 3,
      "ruangan_nama": "Lab Komputer 1"
    }
  ],
  "count": 1
}
```

---

### 2. Create Pertemuan (Manual)
Untuk membuat pertemuan secara manual (misal: pengganti, tambahan, atau back-filling).

```http
POST /api/v1/pertemuan
```

**Request Body:**
```json
{
  "kelas_id": 10,
  "tanggal_pertemuan": "2026-02-01",
  "pertemuan_ke": 5,
  "status": "Scheduled",
  "ruangan_id": 3,         // Optional: Override Ruangan
  "jam_mulai": "13:00",    // Optional: Override Waktu (HH:MM)
  "jam_selesai": "15:30",  // Optional: Override Waktu (HH:MM)
  "topik_materi": "Topik Tambahan",
  "catatan_dosen": "Catatan Admin"
}
```

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `kelas_id` | int | ✅ | ID Kelas |
| `tanggal_pertemuan` | string | ✅ | YYYY-MM-DD |
| `pertemuan_ke` | int | ✅ | Nomor urut pertemuan (1-16) |
| `status` | string | ❌ | `Scheduled` (default), `Ongoing`, `Completed` |
| `ruangan_id` | int | ❌ | ID Ruangan (jika beda dari jadwal) |
| `jam_mulai` | string | ❌ | HH:MM (jika beda dari jadwal) |
| `jam_selesai` | string | ❌ | HH:MM (jika beda dari jadwal) |

**Success Response (201 Created):**
```json
{
  "message": "Pertemuan berhasil dibuat",
  "data": {
    "pertemuan_id": 2,
    "pertemuan_ke": 5,
    "status": "Scheduled",
    "jam_terjadwal": "13:00 - 15:30",
    "ruangan_nama": "Lab Komputer 1" // Sesuai override atau jadwal
    ...
  }
}
```

---

### 3. Get Detail Pertemuan

```http
GET /api/v1/pertemuan/:id
```

**Response:** Same as single item in list response.

---

### 4. Edit Pertemuan

```http
PUT /api/v1/pertemuan/:id
```

**Request Body (semua field optional):**
```json
{
  "pertemuan_ke": 5,
  "tanggal_pertemuan": "2026-01-30",
  "status": "Cancelled",
  "topik_materi": "Updated Topic",
  "catatan_dosen": "Catatan admin",
  "ruangan_id": 4,           // Optional Override
  "jam_mulai": "08:00",      // Optional Override
  "jam_selesai": "10:00"     // Optional Override
}
```

**Field Validation:**
| Field | Validation |
|-------|------------|
| `pertemuan_ke` | 1-16, tidak boleh duplikat untuk kelas yang sama |
| `status` | `Scheduled`, `Ongoing`, `Completed`, `Cancelled` |
| `tanggal_pertemuan` | Format `YYYY-MM-DD` |

**Success Response:**
```json
{
  "message": "Pertemuan berhasil diupdate",
  "data": { ... }
}
```

**Error Response (Duplikat pertemuan_ke):**
```json
{
  "error": "pertemuan ke-5 sudah ada untuk kelas ini"
}
```

---

### 5. Restart Pertemuan

Untuk menghidupkan kembali pertemuan yang Completed/Cancelled.

```http
POST /api/v1/pertemuan/:id/restart
```

**Request Body:** None required

**Response:**
```json
{
  "message": "Pertemuan berhasil di-restart",
  "data": {
    "pertemuan_id": 5,
    "status": "Ongoing",
    "waktu_mulai": "2026-01-28T10:35:00+07:00",
    ...
  }
}
```

**Error Response:**
```json
{
  "error": "hanya pertemuan Completed atau Cancelled yang dapat di-restart"
}
```

---

### 6. Cancel Pertemuan

```http
DELETE /api/v1/pertemuan/:id
```

**Response:**
```json
{
  "message": "Pertemuan berhasil dibatalkan"
}
```

---

## Use Cases untuk UI Admin

| Skenario | Action |
|----------|--------|
| Dosen tidak hadir | `PUT` → `status: "Cancelled"` |
| Pertemuan salah dimulai | `DELETE` (cancel) |
| Nomor urut salah | `PUT` → `pertemuan_ke: X` |
| Jadwal dipindah | `PUT` → `tanggal_pertemuan: "YYYY-MM-DD"` |
| Lanjutkan pertemuan | `POST /:id/restart` |

---

## Status Flow

```
Scheduled → Ongoing → Completed
    ↓          ↓          ↓
    └──────────┴──────────┴───→ Cancelled
                          ↓
                    [Admin Restart]
                          ↓
                       Ongoing
```

---

## Authorization

Semua endpoint memerlukan:
- Header: `Authorization: Bearer <token>`
- Role: `admin`
