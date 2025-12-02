# SIAKAD API Documentation

Dokumentasi lengkap API SIAKAD v1.0 - Updated: December 2024

## 📋 Daftar Isi
1. [Pendahuluan](#pendahuluan)
2. [Authentication](#authentication)
3. [Image Upload](#image-upload)
4. [Master Data (Admin)](#master-data-admin)
   - [Fakultas](#fakultas)
   - [Program Studi](#program-studi)
   - [Dosen](#dosen)
   - [Mata Kuliah](#mata-kuliah)
   - [Kurikulum](#kurikulum)
   - [Tahun Akademik](#tahun-akademik)
5. [Akademik](#akademik)
   - [Mahasiswa](#mahasiswa)
   - [Kelas](#kelas)
   - [KRS](#krs)
   - [Tugas](#tugas)
   - [Absensi](#absensi)
6. [Keuangan](#keuangan)
   - [Tagihan](#tagihan)
   - [Pembayaran](#pembayaran)
7. [Informasi](#informasi)
   - [Berita](#berita)
8. [Debug](#debug)

---

## <a name="pendahuluan"></a>1. Pendahuluan

**Base URL**: `http://localhost:8080/api/v1`  
**Production URL**: `https://your-domain.com/api/v1`

**Format Request & Response**: JSON (`application/json`)

**Standar Response Sukses (200/201):**
```json
{
  "message": "Berhasil mengambil data",
  "data": { ... } // Object atau Array
}
```

**Standar Response Error (400/401/404/500):**
```json
{
  "error": "Pesan error yang jelas"
}
```

**Pagination Response:**
```json
{
  "message": "Success",
  "data": [...],
  "pagination": {
    "total_data": 150,
    "current_page": 1,
    "per_page": 10
  }
}
```

---

## <a name="authentication"></a>2. Authentication

### Login
Masuk ke sistem untuk mendapatkan JWT Token.

- **URL**: `/auth/login`
- **Method**: `POST`
- **Auth**: Public

**Request Body:**
```json
{
  "username": "admin",
  "password": "password123"
}
```

**Response Sukses (200 OK):**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR...",
  "refresh_token": "eyJhbGciOiJIUzI1NiIsInR...",
  "user_id": 1,
  "role": "admin",
  "nama_lengkap": "Administrator",
  "email": "admin@university.edu",
  "expires_in": 86400
}
```
> **PENTING**: Token ini harus dikirim di Header setiap request selanjutnya.  
> **Header**: `Authorization: Bearer <TOKEN>`

### Register Mahasiswa
Mendaftarkan akun mahasiswa baru.

- **URL**: `/auth/register/mahasiswa`
- **Method**: `POST`
- **Auth**: Public

**Request Body:**
```json
{
  "mahasiswa_id": 100,
  "username": "mhs123",
  "password": "password123"
}
```

**Response (201 Created):**
```json
{
  "pengguna_id": 1,
  "username": "mhs123",
  "role": "mahasiswa",
  "nama": "Rina Santoso"
}
```

### Register Dosen
Mendaftarkan akun dosen baru.

- **URL**: `/auth/register/dosen`
- **Method**: `POST`
- **Auth**: Public

**Request Body:**
```json
{
  "dosen_id": 5,
  "username": "dosen123",
  "password": "password123"
}
```

### Change Password
Mengganti password user yang sedang login.

- **URL**: `/auth/change-password`
- **Method**: `PUT`
- **Auth**: Bearer Token (All Roles)

**Request Body:**
```json
{
  "old_password": "password123",
  "new_password": "newpassword456"
}
```

---

## <a name="image-upload"></a>3. Image Upload

### Upload Profile Photo
Upload foto profil mahasiswa dengan automatic JPEG compression.

- **URL**: `/upload/profile`
- **Method**: `POST`
- **Auth**: Bearer Token
- **Content-Type**: `multipart/form-data`

**Form Data:**
- `image`: File (JPG/PNG, max 5MB)

**Response (200 OK):**
```json
{
  "message": "Foto profile berhasil diupload",
  "data": {
    "file_name": "profiles/100_1234567890.jpg",
    "file_url": "http://localhost/uploads/profiles/100_1234567890.jpg",
    "file_size": 45632,
    "content_type": "image/jpeg"
  }
}
```

> **Note**: Image akan di-compress otomatis menjadi 400x400px JPEG (quality 85%)

### Upload Absensi Photo
Upload foto saat absensi dengan GPS validation.

- **URL**: `/upload/absensi`
- **Method**: `POST`
- **Auth**: Bearer Token
- **Content-Type**: `multipart/form-data`

**Form Data:**
- `image`: File (JPG/PNG, max 2MB)
- `kelas_id`: Integer (required)

**Response (200 OK):**
```json
{
  "message": "Foto absensi berhasil diupload",
  "data": {
    "file_name": "absensi/100_50_1234567890.jpg",
    "file_url": "http://localhost/uploads/absensi/100_50_1234567890.jpg",
    "file_size": 25632,
    "content_type": "image/jpeg"
  }
}
```

> **Note**: Image akan di-compress otomatis menjadi 300x300px JPEG (quality 75%)

---

## <a name="master-data-admin"></a>4. Master Data (Admin)

### <a name="fakultas"></a>Fakultas

#### Get All Fakultas
- **URL**: `/fakultas`
- **Method**: `GET`
- **Auth**: Admin Only

**Response:**
```json
{
  "message": "Data fakultas berhasil diambil",
  "data": [
    {
      "fakultas_id": 1,
      "kode_fakultas": "FT",
      "nama_fakultas": "Fakultas Teknik"
    }
  ]
}
```

#### Create Fakultas
- **URL**: `/fakultas`
- **Method**: `POST`
- **Auth**: Admin Only

**Request Body:**
```json
{
  "kode_fakultas": "FEB",
  "nama_fakultas": "Fakultas Ekonomi dan Bisnis"
}
```

#### Update/Delete Fakultas
- `PUT /fakultas/:id` - Update fakultas
- `GET /fakultas/:id` - Get by ID
- `DELETE /fakultas/:id` - Delete fakultas

---

### <a name="program-studi"></a>Program Studi

#### Get All Prodi
- **URL**: `/program-studi`
- **Method**: `GET`
- **Auth**: Admin Only

**Response:**
```json
{
  "data": [
    {
      "prodi_id": 1,
      "fakultas_id": 1,
      "kode_prodi": "IF",
      "nama_prodi": "Informatika",
      "jenjang": "S1",
      "nama_fakultas": "Fakultas Teknik"
    }
  ]
}
```

#### Create Prodi
- **URL**: `/program-studi`
- **Method**: `POST`
- **Auth**: Admin Only

**Request Body:**
```json
{
  "fakultas_id": 1,
  "kode_prodi": "SI",
  "nama_prodi": "Sistem Informasi",
  "jenjang": "S1"
}
```

#### Other Endpoints
- `GET /program-studi/:id` - Get by ID
- `GET /program-studi/fakultas/:fakultas_id` - Get by fakultas
- `PUT /program-studi/:id` - Update
- `DELETE /program-studi/:id` - Delete

---

### <a name="dosen"></a>Dosen

#### Get All Dosen
- **URL**: `/dosen`
- **Method**: `GET`
- **Auth**: Admin Only
- **Query Params**: `?q=NamaAtauNIDN&page=1&limit=10`

**Response:**
```json
{
  "data": [
    {
      "dosen_id": 1,
      "nidn": "00123456",
      "nama_dosen": "Dr. Budi Santoso",
      "email": "budi@univ.ac.id",
      "no_telp": "08123456789",
      "nama_prodi": "Informatika"
    }
  ],
  "pagination": {
    "total_data": 50,
    "current_page": 1,
    "per_page": 10
  }
}
```

#### Create Dosen
- **URL**: `/dosen`
- **Method**: `POST`

**Request Body:**
```json
{
  "prodi_id": 1,
  "nidn": "00987654",
  "nama_dosen": "Siti Aminah, M.Kom",
  "email": "siti@univ.ac.id",
  "no_telp": "08123456789"
}
```

#### Other Endpoints  
- `GET /dosen/:id` - Get by ID
- `GET /dosen/prodi/:prodi_id` - Get by prodi  
- `PUT /dosen/:id` - Update
- `DELETE /dosen/:id` - Delete

---

### <a name="mata-kuliah"></a>Mata Kuliah

#### Get All MK
- **URL**: `/mata-kuliah`
- **Method**: `GET`
- **Auth**: Admin, Dosen (Read), Mahasiswa (Read)
- **Query**: `?q=NamaAtauKode`

**Response:**
```json
{
  "data": [
    {
      "matakuliah_id": 10,
      "kode_mk": "IF101",
      "nama_mk": "Algoritma Pemrograman",
      "sks": 3,
      "semester_wajib": 1,
      "tipe_mk": "Wajib",
      "deskripsi": "Mata kuliah dasar pemrograman"
    }
  ]
}
```

#### Create MK
- **URL**: `/mata-kuliah`
- **Method**: `POST`
- **Auth**: Admin Only

**Request Body:**
```json
{
  "kurikulum_id": 1,
  "kode_mk": "IF202",
  "nama_mk": "Struktur Data",
  "sks": 3,
  "semester_wajib": 2,
  "tipe_mk": "Wajib",
  "deskripsi": "Mempelajari struktur data dasar"
}
```

---

### <a name="kurikulum"></a>Kurikulum

#### CRUD Kurikulum
- `POST /kurikulum` - Create
- `GET /kurikulum` - Get All
- `GET /kurikulum/:id` - Get by ID
- `GET /kurikulum/prodi/:prodi_id` - Get by Prodi
- `PUT /kurikulum/:id` - Update
- `DELETE /kurikulum/:id` - Delete

**Create Request:**
```json
{
  "prodi_id": 1,
  "kode_kurikulum": "KUR2024",
  "nama_kurikulum": "Kurikulum Merdeka 2024",
  "tahun_mulai": 2024,
  "status_kurikulum": true
}
```

---

### <a name="tahun-akademik"></a>Tahun Akademik

#### CRUD Tahun Akademik
- `POST /tahun-akademik` - Create
- `GET /tahun-akademik` - Get All
- `GET /tahun-akademik/:id` - Get by ID
- `GET /tahun-akademik/active` - Get Active TA
- `PUT /tahun-akademik/:id` - Update
- `DELETE /tahun-akademik/:id` - Delete

**Create Request:**
```json
{
  "kode_tahun": "20241",
  "nama_tahun": "Ganjil 2024/2025",
  "semester": "Ganjil",
  "status_krs": "Dibuka",
  "status_penilaian": "Ditutup"
}
```

---

## <a name="akademik"></a>5. Akademik

### <a name="mahasiswa"></a>Mahasiswa

#### Get All Mahasiswa
- **URL**: `/mahasiswa`
- **Method**: `GET`
- **Auth**: Admin (Full), Dosen (Read-only)
- **Query**: `?q=NamaAtauNIM&page=1&limit=10`

**Response:**
```json
{
  "data": [
    {
      "mahasiswa_id": 100,
      "nim": "12345678",
      "nama_mahasiswa": "Rina Santoso",
      "angkatan": 2024,
      "nama_prodi": "Informatika",
      "status_mahasiswa": "Aktif",
      "email": "rina@student.univ.ac.id"
    }
  ],
  "pagination": {
    "total_data": 200,
    "current_page": 1,
    "per_page": 10
  }
}
```

#### Create Mahasiswa
- **URL**: `/mahasiswa`
- **Method**: `POST`
- **Auth**: Admin Only

**Request Body:**
```json
{
  "prodi_id": 1,
  "dosen_pa_id": 5,
  "nim": "12345678",
  "nama_mahasiswa": "Rina Santoso",
  "angkatan": 2024,
  "email": "rina@student.univ.ac.id",
  "no_telp": "08567890123",
  "alamat": "Jl. Merdeka No. 1",
  "status_mahasiswa": "Aktif"
}
```

#### Get My Profile (Self-Service)
- **URL**: `/my/profile`
- **Method**: `GET`
- **Auth**: Mahasiswa Only
- **Description**: Mengambil data profil lengkap mahasiswa yang sedang login (termasuk Prodi & Dosen PA).

**Response:**
```json
{
  "message": "Profile retrieved successfully",
  "data": {
    "mahasiswa_id": 100,
    "nim": "12345678",
    "nama_mahasiswa": "Rina Santoso",
    "angkatan": 2024,
    "email": "rina@student.univ.ac.id",
    "no_telp": "08567890123",
    "alamat": "Jl. Merdeka No. 1",
    "status_mahasiswa": "Aktif",
    "prodi_id": 1,
    "dosen_pa_id": 5,
    "ipk_kumulatif": 3.50,
    "total_sks_lulus": 20
  }
}
```

#### Update My Profile (Self-Service)
- **URL**: `/my/profile`
- **Method**: `PATCH`
- **Auth**: Mahasiswa Only

**Request Body:**
```json
{
  "email": "newemail@student.univ.ac.id",
  "no_telp": "08111222333",
  "alamat": "Jl. Baru No. 123",
  "foto_url": "http://url-to-new-photo.jpg"
}
```

> **Note**: Mahasiswa hanya bisa update email, no_telp, alamat, dan foto_url. Field lain (NIM, Nama, Prodi) read-only.

#### Other Endpoints
- `GET /mahasiswa/:id` - Get by ID
- `GET /mahasiswa/prodi/:prodi_id` - Get by Prodi
- `GET /mahasiswa/angkatan/:angkatan` - Get by Angkatan
- `PUT /mahasiswa/:id` - Update (Admin)
- `DELETE /mahasiswa/:id` - Delete (Admin)

---

### <a name="jadwal"></a>Jadwal Kuliah

#### Create Jadwal (Admin/Dosen)
- **URL**: `/jadwal` (Admin) or `/dosen/jadwal` (Dosen)
- **Method**: `POST`
- **Auth**: Admin / Dosen
- **Request Body**:
```json
{
  "kelas_id": 10,
  "hari": "Senin",
  "jam_mulai": "08:00",
  "jam_selesai": "10:00",
  "ruangan": "A101"
}
```

#### Get My Schedule (Mahasiswa/Dosen)
- **URL**: `/my/jadwal`
- **Method**: `GET`
- **Auth**: Mahasiswa / Dosen
- **Description**:
    - **Mahasiswa**: Mengembalikan jadwal kuliah berdasarkan KRS yang disetujui.
    - **Dosen**: Mengembalikan jadwal mengajar.

**Response:**
```json
{
  "message": "Jadwal berhasil diambil",
  "data": [
    {
      "jadwal_id": 1,
      "kelas_id": 10,
      "nama_kelas": "A",
      "mata_kuliah": "Algoritma Pemrograman",
      "kode_mk": "IF101",
      "sks": 3,
      "dosen": "Dr. Budi Santoso",
      "hari": "Senin",
      "jam_mulai": "08:00",
      "jam_selesai": "10:00",
      "ruangan": "A101",
      "tahun_akademik": "Ganjil 2024/2025"
    }
  ]
}
```

#### Get Jadwal by Kelas
- **URL**: `/jadwal/kelas/:kelas_id`
- **Method**: `GET`

---

### <a name="kelas"></a>Kelas Perkuliahan

#### CRUD Kelas
- `POST /kelas` - Create (Admin)
- `GET /kelas` - Get All (All Roles)
- `GET /kelas/:id` - Get by ID
- `GET /kelas/matakuliah/:matakuliah_id` - Get by MK
- `GET /kelas/tahun-akademik/:tahun_akademik_id` - Get by TA
- `PUT /kelas/:id` - Update (Admin)
- `DELETE /kelas/:id` - Delete (Admin)

**Create Request:**
```json
{
  "matakuliah_id": 10,
  "tahun_akademik_id": 5,
  "dosen_id": 3,
  "nama_kelas": "A",
  "kuota": 40
}
```

---

### <a name="krs"></a>KRS (Kartu Rencana Studi)

#### Ambil KRS (Mahasiswa)
- **URL**: `/mahasiswa/krs`
- **Method**: `POST`
- **Auth**: Mahasiswa Only

**Request Body:**
```json
{
  "kelas_id": 50,
  "tahun_akademik_id": 5
}
```

#### Get KRS Mahasiswa
- **URL**: `/mahasiswa/krs/saya/:mahasiswa_id`
- **Method**: `GET`
- **Auth**: Mahasiswa Only

#### Get KRS with Details
- **URL**: `/mahasiswa/krs/detail/:mahasiswa_id/:tahun_akademik_id`
- **Method**: `GET`
- **Auth**: Mahasiswa, Dosen, Admin

#### Approve KRS (Dosen)
- **URL**: `/dosen/krs/:id/approve`
- **Method**: `PUT`
- **Auth**: Dosen Only

---

### <a name="tugas"></a>Tugas

#### Buat Tugas (Dosen)
- **URL**: `/dosen/tugas`
- **Method**: `POST`
- **Auth**: Dosen Only

**Request Body:**
```json
{
  "kelas_id": 50,
  "judul": "Tugas 1: Algoritma",
  "deskripsi": "Kerjakan soal bab 1 halaman 10-12",
  "deadline": "2024-10-10T23:59:00Z",
  "jenis": "Tugas",
  "file_soal": "http://link-ke-file-soal.pdf"
}
```

#### Get Tugas by Kelas
- **URL**: `/dosen/tugas/kelas/:kelas_id` atau `/mahasiswa/tugas/kelas/:kelas_id`
- **Method**: `GET`

#### Submit Tugas (Mahasiswa)
- **URL**: `/mahasiswa/tugas/:id/submit`
- **Method**: `POST`
- **Auth**: Mahasiswa Only

**Request Body:**
```json
{
  "file_tugas": "http://link-ke-jawaban-saya.pdf",
  "catatan": "Maaf pak sedikit terlambat"
}
```

#### Beri Nilai Tugas (Dosen)
- **URL**: `/dosen/tugas/submission/:id/grade`
- **Method**: `PUT`
- **Auth**: Dosen Only

**Request Body:**
```json
{
  "nilai": 85.5,
  "komentar_dosen": "Bagus, tapi perhatikan kerapihan kode."
}
```

---

### <a name="absensi"></a>Absensi

#### Create Absensi with Photo & GPS (Mahasiswa)
- **URL**: `/mahasiswa/absensi`
- **Method**: `POST`
- **Auth**: Mahasiswa Only
- **Content-Type**: `multipart/form-data`

**Form Data:**
```
krs_id: 500
pertemuan_ke: 1
status_kehadiran: "Hadir"
latitude: -6.200000
longitude: 106.816666
akurasi_lokasi: 10.5
catatan: "Sehat"
foto: [FILE] (optional)
```

**Response:**
```json
{
  "message": "Absensi berhasil dibuat",
  "data": {
    "absensi_id": 1001,
    "krs_id": 500,
    "pertemuan_ke": 1,
    "tanggal": "2024-12-01",
    "status_kehadiran": "Hadir",
    "waktu_absen": "2024-12-01T08:30:00Z",
    "latitude": -6.200000,
    "longitude": 106.816666,
    "foto_url": "http://localhost/uploads/absensi/100_50_1234567890.jpg"
  }
}
```

> **Features**:
> - Geofencing validation (must be within 1km of campus)
> - Automatic photo compression to JPEG 300x300
> - Duplicate check per pertemuan

#### Get Absensi by KRS
- **URL**: `/mahasiswa/absensi/krs/:krs_id` or `/dosen/absensi/krs/:krs_id`
- **Method**: `GET`

#### Get Absensi Stats
- **URL**: `/mahasiswa/absensi/stats?mahasiswa_id=100&tahun_akademik_id=5`
- **Method**: `GET`
- **Auth**: Mahasiswa Only

**Response:**
```json
{
  "message": "Success",
  "data": {
    "total_pertemuan": 14,
    "total_hadir": 12,
    " total_sakit": 1,
    "total_izin": 1,
    "total_alpha": 0,
    "persentase_kehadiran": 85.71
  }
}
```

#### Update Absensi (Dosen)
- **URL**: `/dosen/absensi/:id`
- **Method**: `PUT`
- **Auth**: Dosen Only

#### Delete Absensi (Dosen)
- **URL**: `/dosen/absensi/:id`
- **Method**: `DELETE`
- **Auth**: Dosen Only

---

## <a name="keuangan"></a>6. Keuangan

### <a name="tagihan"></a>Tagihan

#### Create Tagihan (Admin)
- **URL**: `/tagihan`
- **Method**: `POST`
- **Auth**: Admin Only

**Request Body:**
```json
{
  "mahasiswa_id": 100,
  "tahun_akademik_id": 5,
  "jumlah_tagihan": 5000000,
  "deskripsi": "UKT Semester Ganjil 2024/2025",
  "tanggal_jatuh_tempo": "2024-08-30"
}
```

#### Other Endpoints
- `GET /tagihan` - Get All
- `GET /tagihan/:id` - Get by ID
- `GET /tagihan/mahasiswa/:mahasiswa_id` - Get by Mahasiswa
- `PUT /tagihan/:id` - Update
- `DELETE /tagihan/:id` - Delete

---

### <a name="pembayaran"></a>Pembayaran

#### Input Pembayaran (Admin)
- **URL**: `/pembayaran`
- **Method**: `POST`
- **Auth**: Admin Only

**Request Body:**
```json
{
  "tagihan_id": 1001,
  "mahasiswa_id": 100,
  "jumlah_bayar": 5000000,
  "metode_bayar": "Transfer Bank",
  "bukti_bayar": "http://link-bukti-transfer.jpg"
}
```

#### Other Endpoints
- `GET /pembayaran` - Get All
- `GET /pembayaran/:id` - Get by ID
- `GET /pembayaran/tagihan/:tagihan_id` - Get by Tagihan
- `GET /pembayaran/mahasiswa/:mahasiswa_id` - Get by Mahasiswa
- `DELETE /pembayaran/:id` - Delete

---

## <a name="informasi"></a>7. Informasi

### <a name="berita"></a>Berita

#### Get All Berita (Public)
- **URL**: `/berita`
- **Method**: `GET`
- **Auth**: Public (No auth required)
- **Query**: `?q=JudulBerita&page=1&limit=10`

**Response:**
```json
{
  "message": "Berhasil mengambil data berita",
  "data": [
    {
      "id": 1,
      "judul": "Pengumuman Libur Semester",
      "konten": "Diberitahukan kepada seluruh mahasiswa...",
      "penulis": "Admin Akademik",
      "kategori": "Pengumuman",
      "gambar_url": "http://example.com/image.jpg",
      "is_published": true,
      "tanggal_terbit": "2024-12-20T08:00:00Z",
      "created_at": "2024-12-19T10:00:00Z"
    }
  ],
  "pagination": {
    "total_data": 25,
    "current_page": 1,
    "per_page": 10
  }
}
```

#### Get Berita By ID (Public)
- **URL**: `/berita/:id`
- **Method**: `GET`
- **Auth**: Public

#### Create Berita (Admin)
- **URL**: `/berita`
- **Method**: `POST`
- **Auth**: Admin Only

**Request Body:**
```json
{
  "judul": "Jadwal KRS Semester Genap",
  "konten": "Pengisian KRS dimulai tanggal...",
  "kategori": "Akademik",
  "gambar_url": "http://example.com/krs.jpg",
  "is_published": true
}
```

#### Update Berita (Admin)
- **URL**: `/berita/:id`
- **Method**: `PUT`
- **Auth**: Admin Only

#### Delete Berita (Admin)
- **URL**: `/berita/:id`
- **Method**: `DELETE`
- **Auth**: Admin Only

---

## <a name="debug"></a>8. Debug Endpoints

### Get Database Stats
- **URL**: `/debug/db-stats`
- **Method**: `GET`
- **Auth**: Public (Should be disabled in production!)

**Response:**
```json
{
  "database": "connected",
  "tables": {
    "fakultas": 5,
    "program_studi": 12,
    "mahasiswa": 200,
    "dosen": 50,
    "kelas": 75
  }
}
```

> **⚠️ WARNING**: Disable this endpoint in production!

---

## Role-Based Access Control

| Role | Access Level |
|------|--------------|
| **Admin** | Full CRUD on all resources |
| **Dosen** | Read mahasiswa, mata kuliah, kelas. Manage tugas, approve KRS, manage absensi |
| **Mahasiswa** | Read mata kuliah, kelas. Manage own KRS, submit tugas, create absensi, update own profile |

---

## Error Codes

| Code | Meaning |
|------|---------|
| 200 | Success |
| 201 | Created |
| 400 | Bad Request (validation error) |
| 401 | Unauthorized (missing/invalid token) |
| 403 | Forbidden (insufficient permissions) |
| 404 | Not Found |
| 500 | Internal Server Error |

---

## Notes
- All timestamps are in ISO 8601 format (UTC)
- Pagination default: page=1, limit=10, max_limit=100
- Image uploads support JPG/PNG, auto-convert to JPEG
- GPS coordinates use decimal degrees format
-  Geofencing radius: 1km from campus

**Last Updated**: December 2024  
**API Version**: 1.0
