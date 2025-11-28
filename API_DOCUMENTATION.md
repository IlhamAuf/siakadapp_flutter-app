# SIAKAD API Documentation

Dokumentasi lengkap API SIAKAD. Dokumentasi ini dirancang agar mudah dipahami oleh pemula maupun profesional.

## 📋 Daftar Isi
1. [Pendahuluan](#pendahuluan)
2. [Authentication](#authentication)
3. [Master Data (Admin)](#master-data-admin)
   - [Fakultas](#fakultas)
   - [Program Studi](#program-studi)
   - [Dosen](#dosen)
   - [Mata Kuliah](#mata-kuliah)
   - [Kurikulum](#kurikulum)
   - [Tahun Akademik](#tahun-akademik)
4. [Akademik](#akademik)
   - [Mahasiswa](#mahasiswa)
   - [Kelas](#kelas)
   - [KRS](#krs)
   - [Tugas](#tugas)
   - [Absensi](#absensi)
5. [Keuangan](#keuangan)
   - [Tagihan](#tagihan)
   - [Pembayaran](#pembayaran)
6. [Informasi](#informasi)
   - [Berita](#berita)

---

## <a name="pendahuluan"></a>1. Pendahuluan

**Base URL**: `http://localhost:8080/api/v1`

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

---

## <a name="authentication"></a>2. Authentication

### Login
Masuk ke sistem untuk mendapatkan Token.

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
  "role": "admin",
  "username": "admin"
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
  "username": "mhs123",
  "password": "password123",
  "nim": "12345678",
  "email": "mhs@univ.ac.id"
}
```

### Ganti Password
Mengganti password user yang sedang login.

- **URL**: `/auth/change-password`
- **Method**: `PUT`
- **Auth**: Bearer Token

**Request Body:**
```json
{
  "old_password": "password123",
  "new_password": "newpassword123"
}
```

---

## <a name="master-data-admin"></a>3. Master Data (Admin)

### <a name="fakultas"></a>Fakultas

#### Get All Fakultas
- **URL**: `/fakultas`
- **Method**: `GET`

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

**Request Body:**
```json
{
  "kode_fakultas": "FEB",
  "nama_fakultas": "Fakultas Ekonomi dan Bisnis"
}
```

### <a name="program-studi"></a>Program Studi

#### Get All Prodi
- **URL**: `/program-studi`
- **Method**: `GET`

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

**Request Body:**
```json
{
  "fakultas_id": 1,
  "kode_prodi": "SI",
  "nama_prodi": "Sistem Informasi",
  "jenjang": "S1"
}
```

### <a name="dosen"></a>Dosen

#### Get All Dosen (Search)
- **URL**: `/dosen`
- **Method**: `GET`
- **Query Params**: `?q=NamaAtauNIDN`

**Response:**
```json
{
  "data": [
    {
      "dosen_id": 1,
      "nidn": "00123456",
      "nama_dosen": "Dr. Budi Santoso",
      "email": "budi@univ.ac.id",
      "nama_prodi": "Informatika"
    }
  ]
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

### <a name="mata-kuliah"></a>Mata Kuliah

#### Get All MK (Search)
- **URL**: `/mata-kuliah`
- **Method**: `GET`
- **Query Params**: `?q=NamaAtauKode`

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
      "tipe_mk": "Wajib"
    }
  ]
}
```

#### Create MK
- **URL**: `/mata-kuliah`
- **Method**: `POST`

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

### <a name="kurikulum"></a>Kurikulum

#### Create Kurikulum
- **URL**: `/kurikulum`
- **Method**: `POST`

**Request Body:**
```json
{
  "prodi_id": 1,
  "kode_kurikulum": "KUR2024",
  "nama_kurikulum": "Kurikulum Merdeka 2024",
  "tahun_mulai": 2024,
  "status_kurikulum": true
}
```

### <a name="tahun-akademik"></a>Tahun Akademik

#### Create Tahun Akademik
- **URL**: `/tahun-akademik`
- **Method**: `POST`

**Request Body:**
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

## <a name="akademik"></a>4. Akademik

### <a name="mahasiswa"></a>Mahasiswa

#### Get All Mahasiswa (Search)
- **URL**: `/mahasiswa`
- **Method**: `GET`
- **Query Params**: `?q=NamaAtauNIM`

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
      "status_mahasiswa": "Aktif"
    }
  ]
}
```

#### Create Mahasiswa
- **URL**: `/mahasiswa`
- **Method**: `POST`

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

### <a name="kelas"></a>Kelas Perkuliahan

#### Create Kelas
- **URL**: `/kelas`
- **Method**: `POST`

**Request Body:**
```json
{
  "matakuliah_id": 10,
  "tahun_akademik_id": 5,
  "dosen_id": 3,
  "nama_kelas": "A",
  "kuota": 40
}
```

### <a name="krs"></a>KRS (Kartu Rencana Studi)

#### Ambil KRS (Mahasiswa)
- **URL**: `/mahasiswa/krs`
- **Method**: `POST`

**Request Body:**
```json
{
  "mahasiswa_id": 100,
  "kelas_id": 50,
  "tahun_akademik_id": 5
}
```

#### Approve KRS (Dosen)
- **URL**: `/dosen/krs/:id/approve`
- **Method**: `PUT`

**Request Body:**
(Kosong, atau JSON kosong `{}`)

### <a name="tugas"></a>Tugas

#### Buat Tugas (Dosen)
- **URL**: `/dosen/tugas`
- **Method**: `POST`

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

#### Submit Tugas (Mahasiswa)
- **URL**: `/mahasiswa/tugas/:id/submit`
- **Method**: `POST`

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

**Request Body:**
```json
{
  "nilai": 85.5,
  "komentar_dosen": "Bagus, tapi perhatikan kerapihan kode."
}
```

### <a name="absensi"></a>Absensi

#### Absen Masuk (Mahasiswa)
- **URL**: `/mahasiswa/absensi`
- **Method**: `POST`

**Request Body:**
```json
{
  "krs_id": 500,
  "pertemuan_ke": 1,
  "latitude": -6.200000,
  "longitude": 106.816666,
  "foto_url": "http://link-foto-selfie.jpg"
}
```

---

## <a name="keuangan"></a>5. Keuangan

### <a name="tagihan"></a>Tagihan

#### Buat Tagihan (Admin)
- **URL**: `/tagihan`
- **Method**: `POST`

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

### <a name="pembayaran"></a>Pembayaran

#### Input Pembayaran (Admin)
- **URL**: `/pembayaran`
- **Method**: `POST`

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

---

## <a name="informasi"></a>6. Informasi

### <a name="berita"></a>Berita

#### Get All Berita (Public)
- **URL**: `/berita`
- **Method**: `GET`
- **Query Params**: `?q=JudulBerita`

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
  ]
}
```

#### Get Berita By ID (Public)
- **URL**: `/berita/:id`
- **Method**: `GET`

**Response:**
```json
{
  "message": "Berhasil mengambil data berita",
  "data": {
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
}
```

#### Create Berita (Admin Only)
- **URL**: `/berita` (Requires Admin Token)
- **Method**: `POST`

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

#### Update Berita (Admin Only)
- **URL**: `/berita/:id` (Requires Admin Token)
- **Method**: `PUT`

**Request Body:**
```json
{
  "judul": "Revisi Jadwal KRS",
  "konten": "Ada perubahan jadwal...",
  "is_published": false
}
```

#### Delete Berita (Admin Only)
- **URL**: `/berita/:id` (Requires Admin Token)
- **Method**: `DELETE`

**Response:**
```json
{
  "message": "Berita berhasil dihapus"
}
```
