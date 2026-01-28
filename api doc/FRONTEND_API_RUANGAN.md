# API Documentation: Master Ruangan & Jadwal Enhancement

## Overview

Dokumentasi perubahan API untuk fitur **Master Ruangan** dan enhancement pada **Jadwal**. Dokumen ini ditujukan untuk tim frontend.

---

## 🆕 Breaking Changes

### ⚠️ Perubahan pada Create/Update Jadwal

| Sebelumnya | Sekarang |
|------------|----------|
| `ruangan`: string (bebas ketik) | `ruangan_id`: int (pilih dari dropdown) |

> **Backward Compatibility:** Field `ruangan` (string) masih diterima tapi **deprecated**. Gunakan `ruangan_id` untuk integrasi baru.

### ⚠️ Response Jadwal Bertambah Field

```diff
{
  "jadwal_id": 10,
  "kelas_id": 5,
+ "ruangan_id": 3,
+ "ruangan_kode": "R101",
  "ruangan": "Ruangan 101",
  ...
}
```

---

## 🆕 New Endpoints: Master Ruangan

### Base URL: `/api/v1/ruangan` (Admin Only)

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| POST | `/ruangan` | Buat ruangan baru |
| GET | `/ruangan` | List semua ruangan |
| GET | `/ruangan/available` | **Untuk dropdown** (active only, simplified) |
| GET | `/ruangan/:id` | Detail ruangan |
| PUT | `/ruangan/:id` | Update ruangan |
| DELETE | `/ruangan/:id` | Soft delete (deactivate) |
| POST | `/ruangan/check-conflict` | **Cek konflik jadwal** |

---

## 1. Get Ruangan untuk Dropdown

**Untuk mengisi dropdown pilihan ruangan di form jadwal.**

```http
GET /api/v1/ruangan/available
```

**Response (200):**
```json
{
  "message": "Data ruangan tersedia",
  "data": [
    { "ruangan_id": 1, "kode_ruangan": "R101", "nama_ruangan": "Ruangan 101" },
    { "ruangan_id": 2, "kode_ruangan": "LAB-1", "nama_ruangan": "Lab Komputer 1" },
    { "ruangan_id": 3, "kode_ruangan": "AULA", "nama_ruangan": "Aula Utama" }
  ],
  "count": 3
}
```

---

## 2. Get All Ruangan (Admin)

```http
GET /api/v1/ruangan?active_only=true
```

**Query Parameters:**
| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `active_only` | bool | `true` | `false` untuk termasuk yang sudah dihapus |

**Response (200):**
```json
{
  "message": "Data ruangan berhasil diambil",
  "data": [
    {
      "ruangan_id": 1,
      "kode_ruangan": "R101",
      "nama_ruangan": "Ruangan 101",
      "kapasitas": 40,
      "gedung": "Gedung A",
      "lantai": 1,
      "fasilitas": "AC, Projector",
      "is_active": true
    }
  ],
  "count": 1
}
```

---

## 3. Create Ruangan

```http
POST /api/v1/ruangan
```

**Request Body:**
```json
{
  "kode_ruangan": "R201",
  "nama_ruangan": "Ruangan 201",
  "kapasitas": 30,
  "gedung": "Gedung A",
  "lantai": 2,
  "fasilitas": "AC, Whiteboard"
}
```

**Field Validation:**
| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `kode_ruangan` | string | ✅ | Kode unik (e.g., R101, LAB-1) |
| `nama_ruangan` | string | ✅ | Nama display |
| `kapasitas` | int | ❌ | Default: 40 |
| `gedung` | string | ❌ | Nama gedung |
| `lantai` | int | ❌ | Nomor lantai |
| `fasilitas` | string | ❌ | Deskripsi fasilitas |

**Success Response (201):**
```json
{
  "message": "Ruangan berhasil dibuat",
  "data": { ... }
}
```

**Error Response (400):**
```json
{
  "error": "kode ruangan sudah digunakan"
}
```

---

## 4. Update Ruangan

```http
PUT /api/v1/ruangan/:id
```

**Request Body (semua field optional):**
```json
{
  "nama_ruangan": "Ruangan 201 (Updated)",
  "kapasitas": 35,
  "is_active": false
}
```

---

## 5. Check Conflict (Sebelum Submit Jadwal)

**Untuk preview apakah ruangan tersedia sebelum submit form jadwal.**

```http
POST /api/v1/ruangan/check-conflict
```

**Request Body:**
```json
{
  "ruangan_id": 1,
  "hari": "Senin",
  "jam_mulai": "08:00",
  "jam_selesai": "10:00",
  "exclude_jadwal_id": 5
}
```

> `exclude_jadwal_id` digunakan saat **edit jadwal** agar tidak conflict dengan dirinya sendiri.

**Response - Available:**
```json
{
  "data": {
    "has_conflict": false,
    "message": "Ruangan tersedia pada waktu tersebut"
  }
}
```

**Response - Conflict:**
```json
{
  "data": {
    "has_conflict": true,
    "message": "Ruangan sedang digunakan pada waktu tersebut",
    "conflicting_slot": {
      "jadwal_id": 10,
      "kelas_id": 5,
      "nama_kelas": "A",
      "mata_kuliah": "Pemrograman Web",
      "dosen": "Dr. John Doe",
      "hari": "Senin",
      "jam_mulai": "08:00",
      "jam_selesai": "10:00"
    }
  }
}
```

---

## 📝 Updated: Create Jadwal

```http
POST /api/v1/admin/jadwal
```

**Request Body (NEW - Recommended):**
```json
{
  "kelas_id": 5,
  "hari": "Senin",
  "jam_mulai": "08:00",
  "jam_selesai": "10:00",
  "ruangan_id": 1
}
```

**Request Body (OLD - Still Works):**
```json
{
  "kelas_id": 5,
  "hari": "Senin",
  "jam_mulai": "08:00",
  "jam_selesai": "10:00",
  "ruangan": "Ruangan 101"
}
```

**Error Response - Conflict (400):**
```json
{
  "error": "ruangan sudah digunakan oleh Kelas A (Pemrograman Web) pada Senin 08:00-10:00"
}
```

---

## 📝 Updated: Update Jadwal

```http
PUT /api/v1/admin/jadwal/:id
```

**Request Body:**
```json
{
  "ruangan_id": 2,
  "jam_mulai": "10:00",
  "jam_selesai": "12:00"
}
```

---

## 🎨 UI Implementation Guide

### Form Jadwal (Admin)

```
┌─────────────────────────────────────────────┐
│ 📅 Buat Jadwal Baru                         │
├─────────────────────────────────────────────┤
│ Kelas:     [Dropdown kelas▾]                │
│ Hari:      [Dropdown hari▾]                 │
│ Jam:       [08:00] - [10:00]                │
│                                             │
│ Ruangan:   [Dropdown ruangan▾]  ⟵ NEW!     │
│            └─ GET /ruangan/available        │
│                                             │
│ ┌─────────────────────────────────────────┐ │
│ │ ⚠️ Ruangan sedang digunakan oleh:      │ │
│ │    Kelas A - Pemrograman Web            │ │
│ │    Senin 08:00-10:00                    │ │
│ └─────────────────────────────────────────┘ │
│        ⟵ Show when conflict detected        │
│                                             │
│ [Cancel]                    [Simpan]        │
└─────────────────────────────────────────────┘
```

### Workflow

```javascript
// 1. Load dropdown ruangan saat form open
const ruanganList = await fetch('/api/v1/ruangan/available');

// 2. Saat user pilih ruangan + hari + jam, check conflict
async function checkConflict() {
  const result = await fetch('/api/v1/ruangan/check-conflict', {
    method: 'POST',
    body: JSON.stringify({
      ruangan_id: selectedRuanganId,
      hari: selectedHari,
      jam_mulai: jamMulai,
      jam_selesai: jamSelesai
    })
  });
  
  if (result.data.has_conflict) {
    showWarning(result.data.conflicting_slot);
    disableSubmitButton();
  }
}

// 3. Submit dengan ruangan_id
async function submitJadwal() {
  await fetch('/api/v1/admin/jadwal', {
    method: 'POST',
    body: JSON.stringify({
      kelas_id: kelasId,
      hari: hari,
      jam_mulai: jamMulai,
      jam_selesai: jamSelesai,
      ruangan_id: ruanganId  // ⟵ Use ID, not string!
    })
  });
}
```

---

## Authorization

Semua endpoint memerlukan:
- Header: `Authorization: Bearer <token>`
- Role: `admin`

---

## Error Codes

| Status | Error Message | Penyebab |
|--------|---------------|----------|
| 400 | `kode ruangan sudah digunakan` | Duplicate kode_ruangan |
| 400 | `ruangan tidak ditemukan` | Invalid ruangan_id |
| 400 | `ruangan tidak aktif` | Ruangan sudah di-soft-delete |
| 400 | `ruangan sudah digunakan oleh...` | Schedule conflict |
| 400 | `ruangan_id atau ruangan harus diisi` | Both fields empty |
