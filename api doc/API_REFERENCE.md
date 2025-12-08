# 📚 SIAKAD API - Complete Documentation

> **Last Updated**: 8 Desember 2024  
> **Base URL Production**: `https://siakad.yusufsoftware.my.id/api/v1`  
> **Base URL Local**: `http://localhost:8080/api/v1`

---

## 📖 Table of Contents

- [Authentication](#authentication)
- [Public Endpoints](#public-endpoints)
- [Admin Endpoints](#admin-endpoints)
- [Dosen Endpoints](#dosen-endpoints)
- [Mahasiswa Endpoints](#mahasiswa-endpoints)
- [Common Response Formats](#common-response-formats)
- [Error Handling](#error-handling)

---

## 🔐 Authentication

All endpoints except `/auth/login` and `/berita` require Bearer token authentication.

### Get Token

**Login** 
```http
POST /auth/login
```

**Request**:
```json
{
  "username": "2024010001",
  "password": "password123"
}
```

**Response** (200 OK):
```json
{
  "status": "success",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user": {
      "username": "2024010001",
      "role": "mahasiswa"
    }
  }
}
```

### Using Token

Include in every authenticated request:

**Header**:
```
Authorization: Bearer {your_token_here}
```

---

## 🌐 Public Endpoints

### Auth

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/auth/login` | Login user |
| POST | `/auth/register/mahasiswa` | Register mahasiswa (if enabled) |
| POST | `/auth/register/dosen` | Register dosen (if enabled) |

### Berita (News)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/berita` | Get all news |
| GET | `/berita/:id` | Get news by ID |

**Example GET `/berita`**:
```json
{
  "data": [
    {
      "berita_id": 1,
      "judul": "Pengumuman Akademik",
      "konten": "...",
      "tanggal_terbit": "2024-12-08",
      "gambar_url": "/uploads/berita_1.jpg"
    }
  ]
}
```

---

## 🔄 Common Authenticated Endpoints

### Change Password

```http
PUT /auth/change-password
Authorization: Bearer {token}
```

**Request**:
```json
{
  "old_password": "password123",
  "new_password": "NewStrongPass123!"
}
```

### Upload Files

**Upload Profile Photo**
```http
POST /upload/profile
Authorization: Bearer {token}
Content-Type: multipart/form-data

Form Fields:
- file: (image file)
```

**Upload Absensi Photo**
```http
POST /upload/absensi
Authorization: Bearer {token}
Content-Type: multipart/form-data

Form Fields:
- file: (image file)
```

---

## 👨‍💼 Admin Endpoints

> **Role Required**: `admin`  
> **Authorization**: Bearer token from admin account

### Fakultas Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/fakultas` | Create fakultas |
| GET | `/fakultas` | Get all fakultas |
| GET | `/fakultas/:id` | Get fakultas by ID |
| PUT | `/fakultas/:id` | Update fakultas |
| DELETE | `/fakultas/:id` | Delete fakultas |

**Example POST `/fakultas`**:
```json
{
  "kode_fakultas": "FT",
  "nama_fakultas": "Fakultas Teknik"
}
```

### Program Studi Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/program-studi` | Create program studi |
| GET | `/program-studi` | Get all prodi |
| GET | `/program-studi/:id` | Get prodi by ID |
| GET | `/program-studi/fakultas/:fakultas_id` | Get prodi by fakultas |
| PUT | `/program-studi/:id` | Update prodi |
| DELETE | `/program-studi/:id` | Delete prodi |

**Example POST `/program-studi`**:
```json
{
  "fakultas_id": 1,
  "kode_prodi": "IF",
  "nama_prodi": "Informatika",
  "jenjang": "S1"
}
```

### Kurikulum Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/kurikulum` | Create kurikulum |
| GET | `/kurikulum` | Get all kurikulum |
| GET | `/kurikulum/:id` | Get kurikulum by ID |
| GET | `/kurikulum/prodi/:prodi_id` | Get kurikulum by prodi |
| PUT | `/kurikulum/:id` | Update kurikulum |
| DELETE | `/kurikulum/:id` | Delete kurikulum |

### Dosen Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/dosen` | Create dosen |
| GET | `/dosen` | Get all dosen |
| GET | `/dosen/:id` | Get dosen by ID |
| GET | `/dosen/prodi/:prodi_id` | Get dosen by prodi |
| PUT | `/dosen/:id` | Update dosen |
| DELETE | `/dosen/:id` | Delete dosen |

**Example POST `/dosen`**:
```json
{
  "prodi_id": 1,
  "nidn": "0001111001",
  "nama_dosen": "Dr. Budi Santoso, M.Kom",
  "email": "budi@univ.ac.id",
  "no_telp": "081234567890"
}
```

### Tahun Akademik Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/tahun-akademik` | Create tahun akademik |
| GET | `/tahun-akademik` | Get all tahun akademik |
| GET | `/tahun-akademik/:id` | Get by ID |
| GET | `/tahun-akademik/active` | Get active tahun akademik |
| PUT | `/tahun-akademik/:id` | Update tahun akademik |
| DELETE | `/tahun-akademik/:id` | Delete tahun akademik |

### Mata Kuliah Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/mata-kuliah` | Create mata kuliah |
| GET | `/mata-kuliah` | Get all mata kuliah |
| GET | `/mata-kuliah/:id` | Get by ID |
| GET | `/mata-kuliah/kurikulum/:kurikulum_id` | Get by kurikulum |
| PUT | `/mata-kuliah/:id` | Update mata kuliah |
| DELETE | `/mata-kuliah/:id` | Delete mata kuliah |

**Example POST `/mata-kuliah`**:
```json
{
  "kurikulum_id": 1,
  "kode_mk": "MK001",
  "nama_mk": "Algoritma dan Pemrograman",
  "sks": 4,
  "semester_wajib": 1,
  "tipe_mk": "Wajib"
}
```

### Mahasiswa Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/mahasiswa` | Create mahasiswa |
| GET | `/mahasiswa` | Get all mahasiswa |
| GET | `/mahasiswa/:id` | Get by ID |
| GET | `/mahasiswa/prodi/:prodi_id` | Get by prodi |
| GET | `/mahasiswa/angkatan/:angkatan` | Get by angkatan |
| PUT | `/mahasiswa/:id` | Update mahasiswa |
| DELETE | `/mahasiswa/:id` | Delete mahasiswa |

**Example POST `/mahasiswa`**:
```json
{
  "prodi_id": 1,
  "dosen_pa_id": 1,
  "nim": "2024010001",
  "nama_mahasiswa": "Ahmad Fauzi",
  "angkatan": 2024,
  "email": "ahmad@student.univ.ac.id",
  "status_mahasiswa": "Aktif"
}
```

### Kelas Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/kelas` | Create kelas |
| GET | `/kelas` | Get all kelas |
| GET | `/kelas/:id` | Get by ID |
| GET | `/kelas/matakuliah/:matakuliah_id` | Get by mata kuliah |
| GET | `/kelas/tahun-akademik/:tahun_akademik_id` | Get by tahun akademik |
| PUT | `/kelas/:id` | Update kelas |
| DELETE | `/kelas/:id` | Delete kelas |

**Example POST `/kelas`**:
```json
{
  "matakuliah_id": 1,
  "tahun_akademik_id": 2,
  "dosen_id": 1,
  "nama_kelas": "IF-A",
  "kuota": 40
}
```

### KRS Management (Admin)

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/krs` | Create KRS |
| GET | `/krs` | Get all KRS |
| GET | `/krs/:id` | Get by ID |
| GET | `/krs/mahasiswa/:mahasiswa_id` | Get by mahasiswa |
| GET | `/krs/detail/:mahasiswa_id/:tahun_akademik_id` | Get KRS with details |
| PUT | `/krs/:id/approve` | Approve/Reject KRS |
| DELETE | `/krs/:id` | Delete KRS |

**Example POST `/krs`**:
```json
{
  "mahasiswa_id": 1,
  "kelas_id": 1,
  "tahun_akademik_id": 2
}
```

**Example PUT `/krs/:id/approve`**:
```json
{
  "status_persetujuan": "Disetujui",
  "catatan_penolakan": ""
}
```

### Tagihan Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/tagihan` | Create tagihan |
| GET | `/tagihan` | Get all tagihan |
| GET | `/tagihan/:id` | Get by ID |
| GET | `/tagihan/mahasiswa/:mahasiswa_id` | Get by mahasiswa |
| PUT | `/tagihan/:id` | Update tagihan |
| DELETE | `/tagihan/:id` | Delete tagihan |

### Pembayaran Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/pembayaran` | Create pembayaran |
| GET | `/pembayaran` | Get all pembayaran |
| GET | `/pembayaran/:id` | Get by ID |
| GET | `/pembayaran/tagihan/:tagihan_id` | Get by tagihan |
| GET | `/pembayaran/mahasiswa/:mahasiswa_id` | Get by mahasiswa |
| DELETE | `/pembayaran/:id` | Delete pembayaran |

### Tugas Management (Admin View)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/tugas` | Get all tugas |
| GET | `/tugas/:id` | Get by ID |
| GET | `/tugas/kelas/:kelas_id` | Get by kelas |

### Berita Management (Admin)

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/berita` | Create berita |
| PUT | `/berita/:id` | Update berita |
| DELETE | `/berita/:id` | Delete berita |

### Jadwal Management (Admin)

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/jadwal` | Create jadwal |
| GET | `/jadwal/kelas/:kelas_id` | Get jadwal by kelas |

**Example POST `/jadwal`**:
```json
{
  "kelas_id": 1,
  "hari": "Senin",
  "jam_mulai": "2000-01-01T08:00:00Z",
  "jam_selesai": "2000-01-01T10:00:00Z",
  "ruangan": "Lab 301"
}
```

---

## 👨‍🏫 Dosen Endpoints

> **Role Required**: `dosen`  
> **Prefix**: `/dosen/*`

### Read-Only Access

**Mahasiswa** (Read-only):
```http
GET /dosen/mahasiswa
GET /dosen/mahasiswa/:id
GET /dosen/mahasiswa/prodi/:prodi_id
GET /dosen/mahasiswa/angkatan/:angkatan
```

**Mata Kuliah** (Read-only):
```http
GET /dosen/mata-kuliah
GET /dosen/mata-kuliah/:id
GET /dosen/mata-kuliah/kurikulum/:kurikulum_id
```

**Kelas** (Read-only):
```http
GET /dosen/kelas
GET /dosen/kelas/:id
```

### KRS Management (Dosen PA)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/dosen/krs` | Get all KRS |
| GET | `/dosen/krs/:id` | Get by ID |
| GET | `/dosen/krs/mahasiswa/:mahasiswa_id` | Get by mahasiswa |
| GET | `/dosen/krs/detail/:mahasiswa_id/:tahun_akademik_id` | Get detailed KRS |
| PUT | `/dosen/krs/:id/approve` | Approve/Reject KRS |

**Example PUT `/dosen/krs/:id/approve`**:
```json
{
  "mahasiswa_id": 1,
  "status_persetujuan": "Disetujui"
}
```

> ⚠️ **Authorization**: Dosen can only approve KRS from their "anak bimbingan" (mahasiswa with matching `dosen_pa_id`)

### Tugas Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/dosen/tugas` | Create tugas |
| GET | `/dosen/tugas/:id` | Get by ID |
| GET | `/dosen/tugas/kelas/:kelas_id` | Get by kelas |
| PUT | `/dosen/tugas/:id` | Update tugas |
| DELETE | `/dosen/tugas/:id` | Delete tugas |
| PUT | `/dosen/tugas/submission/:id/grade` | Grade submission |

**Example POST `/dosen/tugas`**:
```json
{
  "kelas_id": 1,
  "judul": "Tugas Algoritma 1",
  "deskripsi": "Buat program sorting",
  "deadline": "2024-12-20T23:59:59Z"
}
```

**Example PUT `/dosen/tugas/submission/:id/grade`**:
```json
{
  "nilai": 85,
  "feedback": "Bagus, tapi bisa dioptimasi"
}
```

### Absensi Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/dosen/absensi/krs/:krs_id` | Get absensi by KRS |
| PUT | `/dosen/absensi/:id` | Update absensi |
| DELETE | `/dosen/absensi/:id` | Delete absensi |

### Jadwal Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/dosen/jadwal` | Create jadwal |
| GET | `/dosen/jadwal/kelas/:kelas_id` | Get jadwal by kelas |

---

## 👨‍🎓 Mahasiswa Endpoints

> **Role Required**: `mahasiswa`  
> **Prefix**: `/my/*`

### Profile

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/my/profile` | Get my profile |
| PATCH | `/my/profile` | Update profile |

**Response GET `/my/profile`**:
```json
{
  "data": {
    "mahasiswa_id": 1,
    "nim": "2024010001",
    "nama_mahasiswa": "Ahmad Fauzi",
    "email": "ahmad@student.univ.ac.id",
    "angkatan": 2024,
    "status_mahasiswa": "Aktif",
    "prodi": {
      "nama_prodi": "Informatika",
      "jenjang": "S1"
    },
    "dosen_pa": {
      "nama_dosen": "Dr. Budi Santoso, M.Kom"
    }
  }
}
```

### Jadwal (Schedule)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/my/jadwal` | Get my schedule (Smart Endpoint) |

**Response**:
```json
{
  "data": [
    {
      "jadwal_id": 1,
      "krs_id": 1001,
      "kelas_id": 1,
      "mata_kuliah": "Algoritma dan Pemrograman",
      "kode_mk": "MK001",
      "sks": 4,
      "dosen": "Dr. Budi Santoso, M.Kom",
      "hari": "Senin",
      "jam_mulai": "2000-01-01T08:00:00Z",
      "jam_selesai": "2000-01-01T10:00:00Z",
      "ruangan": "Lab 301",
      "tahun_akademik": "2024/2025 Ganjil"
    }
  ]
}
```

### Mata Kuliah (Read-only)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/my/mata-kuliah` | Get all mata kuliah |
| GET | `/my/mata-kuliah/:id` | Get by ID |
| GET | `/my/mata-kuliah/kurikulum/:kurikulum_id` | Get by kurikulum |

### Kelas (Read-only)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/my/kelas` | Get all kelas |
| GET | `/my/kelas/:id` | Get by ID |

### KRS Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/my/krs` | Create KRS (enroll) |
| GET | `/my/krs/saya/:mahasiswa_id` | Get my KRS |
| GET | `/my/krs/detail/:mahasiswa_id/:tahun_akademik_id` | Get detailed KRS |
| DELETE | `/my/krs/:id` | Delete KRS (unenroll) |

**Example POST `/my/krs`**:
```json
{
  "mahasiswa_id": 1,
  "kelas_id": 1,
  "tahun_akademik_id": 2
}
```

> ⚠️ **Authorization**: Mahasiswa can only manage their own KRS (matching `mahasiswa_id`)

### Tugas (Assignments)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/my/tugas/kelas/:kelas_id` | Get tugas by kelas |
| GET | `/my/tugas/:id` | Get tugas detail |
| POST | `/my/tugas/:id/submit` | Submit tugas |

**Example POST `/my/tugas/:id/submit`**:
```json
{
  "file_url": "/uploads/tugas_submission.pdf",
  "catatan": "Sudah selesai pak"
}
```

### Absensi (Attendance)

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/my/absensi` | Create absensi (check-in) |
| GET | `/my/absensi/krs/:krs_id` | Get absensi by KRS |
| GET | `/my/absensi/next` | Get next pertemuan |
| GET | `/my/absensi/stats` | Get attendance statistics |

**Example POST `/my/absensi`**:
```json
{
  "krs_id": 1001,
  "pertemuan_ke": 1,
  "status_kehadiran": "Hadir",
  "foto_selfie": "/uploads/absensi_1.jpg",
  "lokasi_lat": -6.200000,
  "lokasi_lng": 106.816666
}
```

**Response GET `/my/absensi/stats`**:
```json
{
  "data": {
    "total_pertemuan": 28,
    "total_hadir": 24,
    "total_izin": 2,
    "total_sakit": 1,
    "total_alpha": 1,
    "persentase_kehadiran": 85.71
  }
}
```

**Response GET `/my/absensi/next`**:
```json
{
  "data": [
    {
      "krs_id": 1001,
      "pertemuan_ke": 8,
      "kelas_id": 1,
      "mata_kuliah": "Algoritma dan Pemrograman",
      "dosen": "Dr. Budi Santoso, M.Kom"
    }
  ]
}
```

### Nilai (Grades)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/my/nilai` | Get all my nilai |
| GET | `/my/khs/:tahun_akademik_id` | Get KHS (semester transcript) |
| GET | `/my/transkrip` | Get full transkrip with IPK |

**Response GET `/my/khs/:tahun_akademik_id`**:
```json
{
  "data": {
    "tahun_akademik": "2024/2025 Ganjil",
    "nilai": [
      {
        "kode_mk": "MK001",
        "nama_mk": "Algoritma dan Pemrograman",
        "sks": 4,
        "nilai_angka": 85,
        "nilai_huruf": "A",
        "bobot": 4.0
      }
    ],
    "ips": 3.75,
    "total_sks": 20
  }
}
```

**Response GET `/my/transkrip`**:
```json
{
  "data": {
    "mahasiswa": {
      "nim": "2024010001",
      "nama": "Ahmad Fauzi"
    },
    "nilai_per_semester": [...],
    "ipk": 3.80,
    "total_sks_lulus": 120
  }
}
```

### Tagihan & Pembayaran

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/my/tagihan` | Get my tagihan |
| GET | `/my/pembayaran/history` | Get payment history |

**Response GET `/my/tagihan`**:
```json
{
  "data": [
    {
      "tagihan_id": 1,
      "jenis_tagihan": "SPP",
      "jumlah_tagihan": 5000000,
      "tanggal_terbit": "2024-09-01",
      "tanggal_jatuh_tempo": "2024-09-10",
      "status_pembayaran": "Lunas",
      "tahun_akademik": "2024/2025 Ganjil"
    }
  ]
}
```

---

## 📋 Common Response Formats

### Success Response

```json
{
  "status": "success",
  "data": {...},
  "message": "Operation successful"
}
```

### Error Response

```json
{
  "status": "error",
  "message": "Error description"
}
```

### Validation Error

```json
{
  "status": "error",
  "message": "Validation failed",
  "errors": {
    "field_name": "Error message"
  }
}
```

---

## ⚠️ Error Codes

| Code | Description | Common Causes |
|------|-------------|---------------|
| 400 | Bad Request | Invalid input, validation failed |
| 401 | Unauthorized | Missing/invalid token, wrong credentials |
| 403 | Forbidden | Insufficient permissions, wrong role |
| 404 | Not Found | Resource doesn't exist |
| 409 | Conflict | Duplicate entry (e.g., NIM already exists) |
| 500 | Internal Server Error | Server-side error |

---

## 🔍 Query Parameters

Many GET endpoints support query parameters for filtering:

**Pagination**:
```
?page=1&limit=20
```

**Filtering**:
```
?status_mahasiswa=Aktif
?tahun_akademik_id=2
```

**Search**:
```
?search=Ahmad
```

---

## 📊 Postman Collection

Import the complete Postman collection for testing:

File: `SIAKAD_API_COMPLETE.postman_collection.json`

---

**Total Endpoints**: 100+  
**Roles Supported**: Admin, Dosen, Mahasiswa  
**Authentication**: JWT Bearer Token  
**Documentation Status**: ✅ Complete

---

*For issues or questions, refer to the main documentation or contact support.*
