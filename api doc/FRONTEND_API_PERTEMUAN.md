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
GET /api/v1/admin/pertemuan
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
      "dosen_nama": "Dr. John Doe"
    }
  ],
  "count": 1
}
```

---

### 2. Get Detail Pertemuan

```http
GET /api/v1/admin/pertemuan/:id
```

**Response:** Same as single item in list response.

---

### 3. Edit Pertemuan

```http
PUT /api/v1/admin/pertemuan/:id
```

**Request Body (semua field optional):**
```json
{
  "pertemuan_ke": 5,
  "tanggal_pertemuan": "2026-01-30",
  "status": "Cancelled",
  "topik_materi": "Updated Topic",
  "catatan_dosen": "Catatan admin"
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

### 4. Restart Pertemuan

Untuk menghidupkan kembali pertemuan yang Completed/Cancelled.

```http
POST /api/v1/admin/pertemuan/:id/restart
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

### 5. Cancel Pertemuan

```http
DELETE /api/v1/admin/pertemuan/:id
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
