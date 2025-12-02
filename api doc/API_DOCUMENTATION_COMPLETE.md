b# SIAKAD API Documentation

This document provides a comprehensive reference for the SIAKAD API.

## Base URL
`http://localhost:8080/api/v1`

## Authentication
Most endpoints require a Bearer Token.
Header: `Authorization: Bearer <token>`

## Response Structure
All API responses follow this standard format:

```json
{
  "code": 200,
  "message": "Success message",
  "data": { ... },
  "error": "Error message (optional)"
}
```

---

## 1. Authentication

### Login
**POST** `/auth/login`

**Request Body:**
```json
{
  "username": "string (required, min:5, max:50)",
  "password": "string (required)"
}
```

**Response Body:**
```json
{
  "token": "string (JWT)",
  "refresh_token": "string",
  "user_id": 1,
  "role": "string (admin|dosen|mahasiswa)",
  "nama_lengkap": "string",
  "email": "string",
  "expires_in": 3600
}
```

### Register Mahasiswa (Public)
**POST** `/auth/register/mahasiswa`

**Request Body:**
```json
{
  "mahasiswa_id": 1,
  "username": "string (required, min:5, max:50)",
  "password": "string (required, min:12, max:128)"
}
```

### Register Dosen (Public)
**POST** `/auth/register/dosen`

**Request Body:**
```json
{
  "dosen_id": 1,
  "username": "string (required, min:5, max:50)",
  "password": "string (required, min:12, max:128)"
}
```

### Change Password
**PUT** `/auth/change-password`
*Requires Authentication*

**Request Body:**
```json
{
  "old_password": "string (required)",
  "new_password": "string (required, min:12, max:128)"
}
```

---

## 2. Master Data (Admin Only)

### Fakultas

#### Create Fakultas
**POST** `/fakultas`

**Request Body:**
```json
{
  "kode_fakultas": "string (required, max:10)",
  "nama_fakultas": "string (required, max:100)"
}
```

#### Get All Fakultas
**GET** `/fakultas`

**Response Body:**
```json
[
  {
    "fakultas_id": 1,
    "kode_fakultas": "string",
    "nama_fakultas": "string"
  }
]
```

#### Update Fakultas
**PUT** `/fakultas/:id`

**Request Body:** Same as Create

#### Delete Fakultas
**DELETE** `/fakultas/:id`

### Program Studi

#### Create Prodi
**POST** `/program-studi`

**Request Body:**
```json
{
  "fakultas_id": 1,
  "kode_prodi": "string (required, max:10)",
  "nama_prodi": "string (required, max:100)",
  "jenjang": "string (required, max:5)"
}
```

#### Get All Prodi
**GET** `/program-studi`

**Response Body:**
```json
[
  {
    "prodi_id": 1,
    "fakultas_id": 1,
    "kode_prodi": "string",
    "nama_prodi": "string",
    "jenjang": "string",
    "nama_fakultas": "string"
  }
]
```

### Kurikulum

#### Create Kurikulum
**POST** `/kurikulum`

**Request Body:**
```json
{
  "prodi_id": 1,
  "kode_kurikulum": "string (required, max:20)",
  "nama_kurikulum": "string (required, max:100)",
  "tahun_mulai": 2023,
  "status_kurikulum": true
}
```

### Tahun Akademik

#### Create Tahun Akademik
**POST** `/tahun-akademik`

**Request Body:**
```json
{
  "kode_tahun": "string (required, max:10)",
  "nama_tahun": "string (required, max:50)",
  "semester": "string (required, max:10)",
  "status_krs": "string (required, max:20)",
  "status_penilaian": "string (required, max:20)"
}
```

### Mata Kuliah

#### Create Mata Kuliah
**POST** `/mata-kuliah`

**Request Body:**
```json
{
  "kurikulum_id": 1,
  "kode_mk": "string (required, max:20)",
  "nama_mk": "string (required, max:150)",
  "sks": 3,
  "semester_wajib": 1,
  "tipe_mk": "string (required, max:20)",
  "deskripsi": "string (optional)"
}
```

### Dosen

#### Create Dosen
**POST** `/dosen`

**Request Body:**
```json
{
  "prodi_id": 1,
  "nidn": "string (required, max:20)",
  "nama_dosen": "string (required, max:150)",
  "email": "string (required, email)",
  "no_telp": "string (max:20)"
}
```

### Mahasiswa

#### Create Mahasiswa
**POST** `/mahasiswa`

**Request Body:**
```json
{
  "prodi_id": 1,
  "dosen_pa_id": 1,
  "nim": "string (required, max:20)",
  "nama_mahasiswa": "string (required, max:150)",
  "angkatan": 2023,
  "email": "string (required, email)",
  "no_telp": "string",
  "alamat": "string",
  "status_mahasiswa": "string (max:20)"
}
```

### Kelas

#### Create Kelas
**POST** `/kelas`

**Request Body:**
```json
{
  "matakuliah_id": 1,
  "tahun_akademik_id": 1,
  "dosen_id": 1,
  "nama_kelas": "string (required, max:20)",
  "kuota": 40
}
```

---

## 3. Academic Features

### KRS (Kartu Rencana Studi)

#### Create KRS (Mahasiswa)
**POST** `/my/krs`

**Request Body:**
```json
{
  "mahasiswa_id": 1,
  "kelas_id": 1,
  "tahun_akademik_id": 1
}
```

#### Approve KRS (Dosen/Admin)
**PUT** `/krs/:id/approve`

**Request Body:**
```json
{
  "krs_id": 1,
  "disetujui": true,
  "catatan": "string"
}
```

### Jadwal

#### Create Jadwal (Admin/Dosen)
**POST** `/jadwal`

**Request Body:**
```json
{
  "kelas_id": 1,
  "hari": "string (required)",
  "jam_mulai": "08:00",
  "jam_selesai": "10:00",
  "ruangan": "string (required)"
}
```

#### Get My Schedule (Authenticated)
**GET** `/my/jadwal`

**Response Body:**
```json
[
  {
    "jadwal_id": 1,
    "kelas_id": 1,
    "nama_kelas": "string",
    "mata_kuliah": "string",
    "kode_mk": "string",
    "sks": 3,
    "dosen": "string",
    "hari": "string",
    "jam_mulai": "string",
    "jam_selesai": "string",
    "ruangan": "string"
  }
]
```

### Absensi

#### Create Absensi (Mahasiswa)
**POST** `/my/absensi`
*Content-Type: multipart/form-data*

**Form Data:**
- `krs_id`: int
- `pertemuan_ke`: int
- `status_kehadiran`: string (Hadir|Izin|Sakit|Alpha)
- `latitude`: float
- `longitude`: float
- `file`: binary (image)

#### Get Absensi Stats (Mahasiswa)
**GET** `/my/absensi/stats`

**Response Body:**
```json
[
  {
    "mahasiswa_id": 1,
    "total_pertemuan": 14,
    "total_hadir": 12,
    "persentase_hadir": 85.7
  }
]
```

### Tugas

#### Create Tugas (Dosen)
**POST** `/dosen/tugas`

**Request Body:**
```json
{
  "kelas_id": 1,
  "judul": "string (required)",
  "deskripsi": "string",
  "jenis": "string (Tugas|UTS|UAS|Kuis|Proyek)",
  "deadline": "YYYY-MM-DD HH:mm:ss",
  "file_soal": "string",
  "dibuat_oleh": 1
}
```

#### Submit Tugas (Mahasiswa)
**POST** `/my/tugas/:id/submit`

**Request Body:**
```json
{
  "mahasiswa_id": 1,
  "file_tugas": "string (URL/Path)",
  "catatan": "string"
}
```

#### Grade Tugas (Dosen)
**PUT** `/dosen/tugas/submission/:id/grade`

**Request Body:**
```json
{
  "nilai": 85.5,
  "komentar_dosen": "string"
}
```

---

## 4. Finance (Admin Only)

### Tagihan

#### Create Tagihan
**POST** `/tagihan`

**Request Body:**
```json
{
  "mahasiswa_id": 1,
  "tahun_akademik_id": 1,
  "jumlah_tagihan": 5000000,
  "deskripsi": "string",
  "tanggal_terbit": "YYYY-MM-DD",
  "tanggal_jatuh_tempo": "YYYY-MM-DD",
  "status_pembayaran": "string"
}
```

### Pembayaran

#### Create Pembayaran
**POST** `/pembayaran`

**Request Body:**
```json
{
  "tagihan_id": 1,
  "mahasiswa_id": 1,
  "jumlah_bayar": 5000000,
  "metode_bayar": "string",
  "bukti_bayar": "string"
}
```

---

## 5. Information

### Berita

#### Create Berita (Admin)
**POST** `/berita`

**Request Body:**
```json
{
  "judul": "string (required)",
  "konten": "string (required)",
  "kategori": "string (required)",
  "gambar_url": "string",
  "is_published": true
}
```

#### Get All Berita (Public)
**GET** `/berita`

---

## 6. Uploads

### Upload Profile Picture
**POST** `/upload/profile`
*Content-Type: multipart/form-data*

**Form Data:**
- `file`: binary (image)

**Response Body:**
```json
{
  "file_name": "string",
  "file_url": "string",
  "file_size": 1024,
  "content_type": "image/jpeg"
}
```
