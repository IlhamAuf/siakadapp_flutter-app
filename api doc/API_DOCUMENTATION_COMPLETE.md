# 📚 SIAKAD API Documentation

**Base URL**: `https://siakad.yusufsoftware.my.id/api/v1`

**Version**: 1.1  
**Last Updated**: 2025-12-03

---

## 🔐 Authentication

All protected endpoints require a JWT token in the Authorization header:

```http
Authorization: Bearer {your_jwt_token}
```

### Get Token
Login endpoint returns:
```json
{
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR...",
    "refresh_token": "eyJhbGciOiJIUzI1NiIsInR...",
    "user_id": 1,
    "role": "mahasiswa",
    "nama_lengkap": "Budi Santoso",
    "email": "budi@student.university.edu",
    "expires_in": 86400
  }
}
```

### Roles
- `admin` - Full system access
- `dosen` - Lecturer access (teaching, grading, attendance)
- `mahasiswa` - Student access (courses, assignments, attendance)

---

## 📋 Table of Contents

1. [Public Endpoints](#public-endpoints)
2. [Authentication Endpoints](#authentication-endpoints)
3. [Admin Endpoints](#admin-endpoints)
4. [Dosen Endpoints](#dosen-endpoints)
5. [Mahasiswa Endpoints](#mahasiswa-endpoints)
6. [Common Endpoints](#common-endpoints)

---

## 🌐 Public Endpoints

### 1. Get All News
```http
GET /berita
```

**Response:**
```json
{
  "message": "Data berita berhasil diambil",
  "data": [
    {
      "berita_id": 1,
      "judul": "Pengumuman Libur Semester",
      "konten": "Libur semester akan dimulai...",
      "penulis": "Admin",
      "kategori": "Pengumuman",
      "gambar_url": "/uploads/berita/image.jpg",
      "is_published": true,
      "tanggal_terbit": "2025-12-01T10:00:00Z"
    }
  ]
}
```

### 2. Get News by ID
```http
GET /berita/:id
```

---

## 🔑 Authentication Endpoints

### 1. Login
```http
POST /auth/login
```

**Request Body:**
```json
{
  "username": "2024010001",
  "password": "password123"
}
```

**Response:**
```json
{
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user_id": 202,
    "role": "mahasiswa",
    "nama_lengkap": "Budi Santoso",
    "email": "budi@student.university.edu",
    "expires_in": 86400
  },
  "message": "Login berhasil"
}
```

### 2. Register Mahasiswa
```http
POST /auth/register/mahasiswa
```

**Request Body:**
```json
{
  "mahasiswa_id": 202,
  "username": "2024010001",
  "password": "password123"
}
```

### 3. Register Dosen
```http
POST /auth/register/dosen
```

**Request Body:**
```json
{
  "dosen_id": 1,
  "username": "dosen001",
  "password": "password123"
}
```

### 4. Change Password
```http
PUT /auth/change-password
```
**Auth Required**: ✅ (Any role)

**Request Body:**
```json
{
  "old_password": "oldpass123",
  "new_password": "newpass456"
}
```

---

## 👨‍💼 Admin Endpoints

All admin endpoints require `role: admin` in JWT token.

### Fakultas Management

#### Create Fakultas
```http
POST /fakultas
```

**Request:**
```json
{
  "kode_fakultas": "FT",
  "nama_fakultas": "Fakultas Teknik"
}
```

**Response:**
```json
{
  "message": "Fakultas berhasil dibuat",
  "data": {
    "fakultas_id": 1,
    "kode_fakultas": "FT",
    "nama_fakultas": "Fakultas Teknik"
  }
}
```

#### Get All Fakultas
```http
GET /fakultas
```

#### Get Fakultas by ID
```http
GET /fakultas/:id
```

#### Update Fakultas
```http
PUT /fakultas/:id
```

#### Delete Fakultas
```http
DELETE /fakultas/:id
```

---

### Program Studi Management

#### Create Program Studi
```http
POST /program-studi
```

**Request:**
```json
{
  "fakultas_id": 1,
  "kode_prodi": "IF",
  "nama_prodi": "Informatika",
  "jenjang": "S1"
}
```

#### Get All Program Studi
```http
GET /program-studi
```

#### Get by Fakultas
```http
GET /program-studi/fakultas/:fakultas_id
```

#### Update Program Studi
```http
PUT /program-studi/:id
```

#### Delete Program Studi
```http
DELETE /program-studi/:id
```

---

### Dosen Management

#### Create Dosen
```http
POST /dosen
```

**Request:**
```json
{
  "prodi_id": 1,
  "nidn": "1234567890",
  "nama_dosen": "Dr. Budi Santoso, M.Kom",
  "email": "budi.dosen@university.edu",
  "no_telp": "081234567890"
}
```

**Response:**
```json
{
  "message": "Dosen berhasil dibuat",
  "data": {
    "dosen_id": 1,
    "prodi_id": 1,
    "nidn": "1234567890",
    "nama_dosen": "Dr. Budi Santoso, M.Kom",
    "email": "budi.dosen@university.edu",
    "no_telp": "081234567890"
  }
}
```

#### Get All Dosen
```http
GET /dosen
```

Query Parameters:
- `q` (optional) - Search by NIDN or name

#### Get Dosen by ID
```http
GET /dosen/:id
```

#### Get Dosen by Program Studi
```http
GET /dosen/prodi/:prodi_id
```

---

### Mahasiswa Management

#### Create Mahasiswa
```http
POST /mahasiswa
```

**Request:**
```json
{
  "prodi_id": 1,
  "dosen_pa_id": 1,
  "nim": "2024010001",
  "nama_mahasiswa": "Budi Santoso",
  "angkatan": 2024,
  "email": "budi@student.university.edu",
  "no_telp": "081234567890",
  "alamat": "Jl. Contoh No. 123",
  "status_mahasiswa": "Aktif"
}
```

**Response:**
```json
{
  "message": "Mahasiswa berhasil dibuat",
  "data": {
    "mahasiswa_id": 202,
    "prodi_id": 1,
    "nim": "2024010001",
    "nama_mahasiswa": "Budi Santoso",
    "nama_prodi": "Informatika",
    "nama_dosen_pa": "Dr. Budi Santoso, M.Kom"
  }
}
```

#### Get All Mahasiswa
```http
GET /mahasiswa
```

Query Parameters:
- `page` (default: 1)
- `per_page` (default: 10)
- `q` (optional) - Search by NIM or name

#### Get Mahasiswa by Angkatan
```http
GET /mahasiswa/angkatan/:angkatan
```

---

### Mata Kuliah Management

#### Create Mata Kuliah
```http
POST /mata-kuliah
```

**Request:**
```json
{
  "kurikulum_id": 1,
  "kode_mk": "IF101",
  "nama_mk": "Pemrograman Dasar",
  "sks": 3,
  "semester_wajib": 1,
  "tipe_mk": "Wajib",
  "deskripsi": "Mata kuliah dasar pemrograman"
}
```

#### Get All Mata Kuliah
```http
GET /mata-kuliah
```

---

### Kelas Management

#### Create Kelas
```http
POST /kelas
```

**Request:**
```json
{
  "matakuliah_id": 1,
  "tahun_akademik_id": 3,
  "dosen_id": 1,
  "nama_kelas": "IF-A",
  "kuota": 50
}
```

**Response:**
```json
{
  "message": "Kelas berhasil dibuat",
  "data": {
    "kelas_id": 1,
    "matakuliah_id": 1,
    "tahun_akademik_id": 3,
    "dosen_id": 1,
    "nama_kelas": "IF-A",
    "kuota": 50
  }
}
```

#### Get All Kelas
```http
GET /kelas
```

**Response (Updated):**
```json
{
  "message": "Data kelas berhasil diambil",
  "data": [
    {
      "kelas_id": 1,
      "matakuliah_id": 1,
      "tahun_akademik_id": 3,
      "dosen_id": 1,
      "nama_kelas": "IF-A",
      "kuota": 50,
      "mata_kuliah": {
        "matakuliah_id": 1,
        "kode_mk": "IF101",
        "nama_mk": "Pemrograman Dasar",
        "sks": 3,
        "semester_wajib": 1
      },
      "dosen": {
        "dosen_id": 1,
        "nidn": "1234567890",
        "nama_dosen": "Dr. Budi Santoso, M.Kom"
      },
      "tahun_akademik": {
        "tahun_akademik_id": 3,
        "nama_tahun": "2024/2025 Ganjil",
        "semester": "Ganjil"
      }
    }
  ]
}
```

---

### KRS Management (Admin)

#### Get All KRS
```http
GET /krs
```

#### Get KRS by Mahasiswa
```http
GET /krs/mahasiswa/:mahasiswa_id
```

#### Get KRS Details
```http
GET /krs/detail/:mahasiswa_id/:tahun_akademik_id
```

**Response:**
```json
{
  "message": "Detail KRS berhasil diambil",
  "data": [
    {
      "krs_id": 1,
      "status_persetujuan": "Disetujui",
      "kode_mk": "IF101",
      "nama_mk": "Pemrograman Dasar",
      "sks": 3,
      "nama_kelas": "IF-A",
      "nama_dosen": "Dr. Budi Santoso, M.Kom",
      "nama_tahun": "2024/2025 Ganjil",
      "semester": "Ganjil"
    }
  ]
}
```

#### Approve KRS
```http
PUT /krs/:id/approve
```

**Request:**
```json
{
  "disetujui": true
}
```

---

### Tahun Akademik Management

#### Create Tahun Akademik
```http
POST /tahun-akademik
```

**Request:**
```json
{
  "kode_tahun": "2024/2025",
  "nama_tahun": "2024/2025 Ganjil",
  "semester": "Ganjil",
  "status_krs": "Buka",
  "status_penilaian": "Ditutup"
}
```

#### Get Active Tahun Akademik
```http
GET /tahun-akademik/active
```

---

## 👨‍🏫 Dosen Endpoints

All dosen endpoints require `role: dosen` in JWT token.

### View Students
```http
GET /dosen/mahasiswa
GET /dosen/mahasiswa/:id
GET /dosen/mahasiswa/prodi/:prodi_id
```

### KRS Management
```http
GET /dosen/krs/mahasiswa/:mahasiswa_id
PUT /dosen/krs/:id/approve
```

### Tugas (Assignment) Management

#### Create Tugas
```http
POST /dosen/tugas
```

**Request:**
```json
{
  "kelas_id": 1,
  "judul": "Tugas 1 - Algoritma Sorting",
  "deskripsi": "Implementasi algoritma sorting",
  "jenis": "Tugas",
  "deadline": "2025-12-15T23:59:59Z"
}
```

#### Get Tugas by Kelas
```http
GET /dosen/tugas/kelas/:kelas_id
```

#### Grade Assignment Submission
```http
PUT /dosen/tugas/submission/:id/grade
```

**Request:**
```json
{
  "nilai": 85,
  "komentar_dosen": "Bagus, tapi masih ada beberapa perbaikan"
}
```

### Absensi Management

#### Get Absensi by KRS
```http
GET /dosen/absensi/krs/:krs_id
```

#### Update Absensi
```http
PUT /dosen/absensi/:id
```

**Request:**
```json
{
  "status_kehadiran": "Hadir"
}
```

---

## 👨‍🎓 Mahasiswa Endpoints

All mahasiswa endpoints require `role: mahasiswa` in JWT token.

### Profile Management

#### Get My Profile
```http
GET /my/profile
```

**Response:**
```json
{
  "status": "success",
  "message": "Profile retrieved successfully",
  "data": {
    "mahasiswa_id": 202,
    "prodi_id": 1,
    "dosen_pa_id": 1,
    "nim": "2024010001",
    "nama_mahasiswa": "Budi Santoso",
    "email": "budi@student.university.edu",
    "foto_url": "/uploads/profiles/2025/12/202_1764693912.jpg",
    "status_mahasiswa": "Aktif",
    "ipk_kumulatif": 3.5,
    "total_sks_lulus": 48,
    "nama_prodi": "Informatika",
    "nama_dosen_pa": "Dr. Budi Santoso, M.Kom"
  }
}
```

#### Update My Profile
```http
PATCH /my/profile
```

**Request:**
```json
{
  "email": "new.email@student.university.edu",
  "no_telp": "081234567890",
  "alamat": "Jl. Baru No. 456"
}
```

---

### KRS Management (Student)

#### View Available Classes
```http
GET /my/kelas
```

**Response (Updated):**
```json
{
  "message": "Data kelas berhasil diambil",
  "data": [
    {
      "kelas_id": 1,
      "matakuliah_id": 1,
      "tahun_akademik_id": 3,
      "dosen_id": 1,
      "nama_kelas": "IF-A",
      "kuota": 50,
      "mata_kuliah": {
        "matakuliah_id": 1,
        "kode_mk": "IF101",
        "nama_mk": "Pemrograman Dasar",
        "sks": 3,
        "semester_wajib": 1
      },
      "dosen": {
        "dosen_id": 1,
        "nidn": "1234567890",
        "nama_dosen": "Dr. Budi Santoso, M.Kom"
      },
      "tahun_akademik": {
        "tahun_akademik_id": 3,
        "nama_tahun": "2024/2025 Ganjil",
        "semester": "Ganjil"
      }
    }
  ]
}
```

#### Add KRS (Enroll in Class)
```http
POST /my/krs
```

**Request:**
```json
{
  "mahasiswa_id": 202,
  "kelas_id": 1,
  "tahun_akademik_id": 3
}
```

**Success Response:**
```json
{
  "data": {
    "krs_id": 1,
    "mahasiswa_id": 202,
    "kelas_id": 1,
    "tahun_akademik_id": 3,
    "status_persetujuan": "Menunggu Persetujuan"
  }
}
```

**Error Responses:**
```json
// Duplicate enrollment
{
  "error": "Mahasiswa sudah mengambil mata kuliah ini di tahun akademik yang sama"
}

// Class full
{
  "error": "Kuota kelas penuh"
}

// Exceeded SKS limit
{
  "error": "Total SKS melebihi batas maksimal (24 SKS)"
}

// KRS period closed
{
  "error": "Periode pengisian KRS belum dibuka"
}
```

#### View My KRS
```http
GET /my/krs/saya/:mahasiswa_id
```

**Response:**
```json
{
  "message": "Data KRS berhasil diambil",
  "data": [
    {
      "krs_id": 1,
      "mahasiswa_id": 202,
      "kelas_id": 1,
      "status_persetujuan": "Disetujui",
      "kelas": {
        "nama_kelas": "IF-A",
        "kuota": 50,
        "mata_kuliah": {
          "kode_mk": "IF101",
          "nama_mk": "Pemrograman Dasar",
          "sks": 3
        },
        "dosen": {
          "nama_dosen": "Dr. Budi Santoso, M.Kom"
        }
      },
      "tahun_akademik": {
        "nama_tahun": "2024/2025 Ganjil",
        "semester": "Ganjil"
      }
    }
  ]
}
```

#### Cancel KRS (Drop Class)
```http
DELETE /my/krs/:id
```

---

### Tugas (Assignments)

#### View Assignments by Class
```http
GET /my/tugas/kelas/:kelas_id
```

#### Submit Assignment
```http
POST /my/tugas/:id/submit
```

**Request (multipart/form-data):**
```
file_tugas: [file]
catatan: "Submission notes"
```

---

### Absensi (Attendance)

#### Create Absensi
```http
POST /my/absensi
```

**Request:**
```json
{
  "krs_id": 1,
  "pertemuan_ke": 1,
  "tanggal": "2025-12-01",
  "status_kehadiran": "Hadir",
  "latitude": -6.200000,
  "longitude": 106.816666,
  "akurasi_lokasi": 10.5,
  "foto_url": "/uploads/absensi/202_1_1733155200.jpg"
}
```

#### Get My Absensi by KRS
```http
GET /my/absensi/krs/:krs_id
```

#### Get Absensi Statistics
```http
GET /my/absensi/stats
```

---

## 🌍 Common Endpoints (All Authenticated Users)

### My Schedule
```http
GET /my/jadwal
```
**Smart endpoint**: Returns schedule based on role
- **Mahasiswa**: Returns class schedule from approved KRS
- **Dosen**: Returns teaching schedule

**Response:**
```json
{
  "message": "Jadwal berhasil diambil",
  "data": [
    {
      "jadwal_id": 1,
      "kelas_id": 1,
      "hari": "Senin",
      "jam_mulai": "08:00:00",
      "jam_selesai": "10:00:00",
      "ruangan": "R.101",
      "kode_mk": "IF101",
      "nama_mk": "Pemrograman Dasar",
      "nama_kelas": "IF-A",
      "nama_dosen": "Dr. Budi Santoso, M.Kom"
    }
  ]
}
```

### Upload Profile Photo
```http
POST /upload/profile
```

**Request (multipart/form-data):**
```
image: [file - max 5MB, JPG/PNG only]
```

**Response:**
```json
{
  "message": "Profile photo uploaded successfully",
  "data": {
    "file_url": "https://siakad.yusufsoftware.my.id/uploads/profiles/2025/12/202_1733155200.jpg"
  }
}
```

### Upload Absensi Photo
```http
POST /upload/absensi
```

---

## ⚠️ Error Responses

### 400 Bad Request
```json
{
  "error": "Validation error message"
}
```

### 401 Unauthorized
```json
{
  "error": "Authorization header required"
}
```
or
```json
{
  "error": "Invalid token"
}
```

### 403 Forbidden
```json
{
  "error": "Access denied",
  "debug": {
    "user_role": "mahasiswa",
    "allowed_roles": ["admin"]
  }
}
```

### 404 Not Found
```json
{
  "error": "Resource tidak ditemukan"
}
```

### 500 Internal Server Error
```json
{
  "error": "Detailed error message"
}
```

---

## 📝 Notes

1. **Date Format**: All dates use ISO 8601 format (`2025-12-01T10:00:00Z`)
2. **Pagination**: Default `per_page=10`, max `per_page=1000`
3. **File Uploads**: Max 5MB for profile photos, auto-resized to 400x400
4. **Token Expiry**: JWT tokens expire in 24 hours
5. **KRS Period**: Can only enroll when `status_krs = "Buka"`
6. **Max SKS**: Students limited to 24 SKS per semester

---

## 🔧 Testing with cURL

### Login Example
```bash
curl -X POST https://siakad.yusufsoftware.my.id/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "2024010001",
    "password": "password123"
  }'
```

### Authenticated Request Example
```bash
curl -X GET https://siakad.yusufsoftware.my.id/api/v1/my/profile \
  -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
```

### Create KRS Example
```bash
curl -X POST https://siakad.yusufsoftware.my.id/api/v1/my/krs \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "mahasiswa_id": 202,
    "kelas_id": 1,
    "tahun_akademik_id": 3
  }'
```

---

**Contact**: Admin SIAKAD  
**Server**: https://siakad.yusufsoftware.my.id
