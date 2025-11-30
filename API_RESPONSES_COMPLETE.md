# 📘 SIAKAD API - Complete Response Documentation

> Dokumentasi lengkap semua response API SIAKAD tanpa terkecuali

## 📌 Response Format Standar

### Success Response (Gin.H)
```json
{
  "message": "Pesan sukses",
  "data": { ... }
}
```

### Success Response (Utils.Response)
```json
{
  "code": 200,
  "message": "Pesan sukses",
  "data": { ... }
}
```

### Error Response
```json
{
  "error": "Pesan error"
}
```

### Validation Error (400)
```json
{
  "error": "Key: 'CreateMahasiswaRequest.nim' Error:Field validation for 'nim' failed on the 'required' tag"
}
```

---

## 🔐 1. AUTHENTICATION API

### 1.1 POST /api/v1/auth/login
**Deskripsi**: Login untuk mendapatkan token JWT

**Request Body**:
```json
{
  "username": "admin",
  "password": "password123"
}
```

**Success Response (200 OK)**:
```json
{
  "message": "Login berhasil",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user_id": 1,
    "role": "admin",
    "nama_lengkap": "Administrator",
    "email": "admin@univ.ac.id",
    "expires_in": 86400
  }
}
```

**Error Response (401 Unauthorized)**:
```json
{
  "error": "Username atau password salah"
}
```

**Error Response (400 Bad Request)**:
```json
{
  "error": "Key: 'LoginRequest.username' Error:Field validation for 'username' failed on the 'required' tag"
}
```

### 1.2 POST /api/v1/auth/register/mahasiswa
**Deskripsi**: Registrasi akun mahasiswa baru

**Request Body**:
```json
{
  "mahasiswa_id": 1,
  "username": "mhs123",
  "password": "password12345"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Akun mahasiswa berhasil dibuat",
  "data": {
    "pengguna_id": 5,
    "username": "mhs123",
    "role": "mahasiswa",
    "nama": "Budi Santoso"
  }
}
```

**Error Response (400 Bad Request)**:
```json
{
  "error": "Mahasiswa tidak ditemukan"
}
```

**Error Response (500 Internal Server Error)**:
```json
{
  "error": "gagal membuat akun, username mungkin sudah digunakan"
}
```

### 1.3 POST /api/v1/auth/register/dosen
**Deskripsi**: Registrasi akun dosen baru

**Request Body**:
```json
{
  "dosen_id": 1,
  "username": "dosen123",
  "password": "password12345"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Akun dosen berhasil dibuat",
  "data": {
    "pengguna_id": 6,
    "username": "dosen123",
    "role": "dosen",
    "nama": "Dr. Ahmad Hidayat"
  }
}
```

### 1.4 PUT /api/v1/auth/change-password
**Headers**: `Authorization: Bearer <token>`

**Request Body**:
```json
{
  "old_password": "password123",
  "new_password": "newpassword456"
}
```

**Success Response (200 OK)**:
```json
{
  "message": "Password berhasil diubah. Silakan login kembali dengan password baru."
}
```

**Error Response (400 Bad Request)**:
```json
{
  "error": "Password lama tidak cocok"
}
```

**Error Response (401 Unauthorized)**:
```json
{
  "error": "User tidak terautentikasi"
}
```

---

## 👨‍🎓 2. MAHASISWA API

### 2.1 POST /api/v1/mahasiswa
**Headers**: `Authorization: Bearer <token>` (Admin only)

**Request Body**:
```json
{
  "prodi_id": 1,
  "dosen_pa_id": 5,
  "nim": "12345678",
  "nama_mahasiswa": "Rina Santoso",
  "angkatan": 2024,
  "email": "rina@student.univ.ac.id",
  "no_telp": "08123456789",
  "alamat": "Jl. Merdeka No. 1",
  "status_mahasiswa": "Aktif"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Mahasiswa berhasil dibuat",
  "data": {
    "mahasiswa_id": 100,
    "prodi_id": 1,
    "dosen_pa_id": 5,
    "nim": "12345678",
    "nama_mahasiswa": "Rina Santoso",
    "angkatan": 2024,
    "email": "rina@student.univ.ac.id",
    "no_telp": "08123456789",
    "alamat": "Jl. Merdeka No. 1",
    "status_mahasiswa": "Aktif",
    "ipk_kumulatif": 0,
    "total_sks_lulus": 0,
    "nama_prodi": "Informatika",
    "nama_dosen_pa": "Dr. Ahmad Hidayat"
  }
}
```

**Error Response (400 Bad Request)**:
```json
{
  "error": "Program studi tidak ditemukan"
}
```

### 2.2 GET /api/v1/mahasiswa
**Headers**: `Authorization: Bearer <token>`
**Query Params**: `?page=1&limit=10&q=rina`

**Success Response (200 OK)**:
```json
{
  "message": "Data mahasiswa berhasil diambil",
  "data": [
    {
      "mahasiswa_id": 100,
      "prodi_id": 1,
      "dosen_pa_id": 5,
      "nim": "12345678",
      "nama_mahasiswa": "Rina Santoso",
      "angkatan": 2024,
      "email": "rina@student.univ.ac.id",
      "no_telp": "08123456789",
      "alamat": "Jl. Merdeka No. 1",
      "status_mahasiswa": "Aktif",
      "ipk_kumulatif": 3.75,
      "total_sks_lulus": 48,
      "nama_prodi": "Informatika",
      "nama_dosen_pa": "Dr. Ahmad Hidayat"
    }
  ],
  "pagination": {
    "total_data": 100,
    "current_page": 1,
    "per_page": 10
  }
}
```

### 2.3 GET /api/v1/mahasiswa/:id
**Success Response (200 OK)**:
```json
{
  "message": "Data mahasiswa berhasil diambil",
  "data": {
    "mahasiswa_id": 100,
    "prodi_id": 1,
    "dosen_pa_id": 5,
    "nim": "12345678",
    "nama_mahasiswa": "Rina Santoso",
    "angkatan": 2024,
    "email": "rina@student.univ.ac.id",
    "no_telp": "08123456789",
    "alamat": "Jl. Merdeka No. 1",
    "status_mahasiswa": "Aktif",
    "ipk_kumulatif": 3.75,
    "total_sks_lulus": 48,
    "nama_prodi": "Informatika",
    "nama_dosen_pa": "Dr. Ahmad Hidayat"
  }
}
```

**Error Response (404 Not Found)**:
```json
{
  "error": "Mahasiswa tidak ditemukan"
}
```

### 2.4 PUT /api/v1/mahasiswa/:id
**Headers**: `Authorization: Bearer <token>` (Admin only)

**Request Body**: (sama dengan POST)

**Success Response (200 OK)**:
```json
{
  "message": "Mahasiswa berhasil diupdate",
  "data": { ... }
}
```

### 2.5 DELETE /api/v1/mahasiswa/:id
**Success Response (200 OK)**:
```json
{
  "message": "Mahasiswa berhasil dihapus"
}
```

---

## 👨‍🏫 3. DOSEN API

### 3.1 POST /api/v1/dosen
**Request Body**:
```json
{
  "prodi_id": 1,
  "nidn": "00123456",
  "nama_dosen": "Dr. Budi Santoso",
  "email": "budi@univ.ac.id",
  "no_telp": "08123456789"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Dosen berhasil dibuat",
  "data": {
    "dosen_id": 1,
    "prodi_id": 1,
    "nidn": "00123456",
    "nama_dosen": "Dr. Budi Santoso",
    "email": "budi@univ.ac.id",
    "no_telp": "08123456789",
    "nama_prodi": "Informatika"
  }
}
```

### 3.2 GET /api/v1/dosen?q=budi
**Success Response (200 OK)**:
```json
{
  "message": "Data dosen berhasil diambil",
  "data": [
    {
      "dosen_id": 1,
      "prodi_id": 1,
      "nidn": "00123456",
      "nama_dosen": "Dr. Budi Santoso",
      "email": "budi@univ.ac.id",
      "no_telp": "08123456789",
      "nama_prodi": "Informatika"
    }
  ]
}
```

---

## 🏛️ 4. FAKULTAS API

### 4.1 POST /api/v1/fakultas
**Request Body**:
```json
{
  "kode_fakultas": "FT",
  "nama_fakultas": "Fakultas Teknik"
}
```

**Success Response (201 Created)**:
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

### 4.2 GET /api/v1/fakultas
**Success Response (200 OK)**:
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

---

## 📚 5. PROGRAM STUDI API

### 5.1 POST /api/v1/program-studi
**Request Body**:
```json
{
  "fakultas_id": 1,
  "kode_prodi": "IF",
  "nama_prodi": "Informatika",
  "jenjang": "S1"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Program studi berhasil dibuat",
  "data": {
    "prodi_id": 1,
    "fakultas_id": 1,
    "kode_prodi": "IF",
    "nama_prodi": "Informatika",
    "jenjang": "S1",
    "nama_fakultas": "Fakultas Teknik"
  }
}
```

### 5.2 GET /api/v1/program-studi
**Success Response (200 OK)**:
```json
{
  "message": "Data program studi berhasil diambil",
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

---

## 📖 6. MATA KULIAH API

### 6.1 POST /api/v1/mata-kuliah
**Request Body**:
```json
{
  "kurikulum_id": 1,
  "kode_mk": "IF101",
  "nama_mk": "Algoritma Pemrograman",
  "sks": 3,
  "semester_wajib": 1,
  "tipe_mk": "Wajib",
  "deskripsi": "Mempelajari dasar-dasar algoritma"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Mata kuliah berhasil dibuat",
  "data": {
    "matakuliah_id": 10,
    "kurikulum_id": 1,
    "kode_mk": "IF101",
    "nama_mk": "Algoritma Pemrograman",
    "sks": 3,
    "semester_wajib": 1,
    "tipe_mk": "Wajib",
    "deskripsi": "Mempelajari dasar-dasar algoritma"
  }
}
```

### 6.2 GET /api/v1/mata-kuliah?q=algoritma
**Success Response (200 OK)**:
```json
{
  "message": "Data mata kuliah berhasil diambil",
  "data": [
    {
      "matakuliah_id": 10,
      "kurikulum_id": 1,
      "kode_mk": "IF101",
      "nama_mk": "Algoritma Pemrograman",
      "sks": 3,
      "semester_wajib": 1,
      "tipe_mk": "Wajib",
      "deskripsi": "Mempelajari dasar-dasar algoritma"
    }
  ]
}
```

---

## 📅 7. TAHUN AKADEMIK API

### 7.1 POST /api/v1/tahun-akademik
**Request Body**:
```json
{
  "kode_tahun": "20241",
  "nama_tahun": "Ganjil 2024/2025",
  "semester": "Ganjil",
  "status_krs": "Dibuka",
  "status_penilaian": "Ditutup"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Tahun akademik berhasil dibuat",
  "data": {
    "tahun_akademik_id": 5,
    "kode_tahun": "20241",
    "nama_tahun": "Ganjil 2024/2025",
    "semester": "Ganjil",
    "status_krs": "Dibuka",
    "status_penilaian": "Ditutup"
  }
}
```

### 7.2 GET /api/v1/tahun-akademik/active
**Success Response (200 OK)**:
```json
{
  "message": "Data tahun akademik aktif berhasil diambil",
  "data": [
    {
      "tahun_akademik_id": 5,
      "kode_tahun": "20241",
      "nama_tahun": "Ganjil 2024/2025",
      "semester": "Ganjil",
      "status_krs": "Dibuka",
      "status_penilaian": "Ditutup"
    }
  ]
}
```

---

## 📝 8. KRS API

### 8.1 POST /api/v1/krs (Mahasiswa) atau /api/v1/mahasiswa/krs
**Headers**: `Authorization: Bearer <token>`

**Request Body**:
```json
{
  "mahasiswa_id": 100,
  "kelas_id": 50,
  "tahun_akademik_id": 5
}
```

**Success Response (201 Created)**:
```json
{
  "message": "KRS berhasil dibuat",
  "data": {
    "krs_id": 500,
    "mahasiswa_id": 100,
    "kelas_id": 50,
    "tahun_akademik_id": 5,
    "status_persetujuan": "Pending",
    "disetujui_oleh_dosen_pa": false,
    "waktu_pengambilan": "2024-11-30T12:00:00Z"
  }
}
```

**Error Response (400 Bad Request - Kuota Penuh)**:
```json
{
  "error": "Kuota kelas sudah penuh"
}
```

**Error Response (400 Bad Request - SKS Melebihi)**:
```json
{
  "error": "Total SKS melebihi batas maksimal (24 SKS)"
}
```

**Error Response (400 Bad Request - KRS Ditutup)**:
```json
{
  "error": "Periode KRS sudah ditutup"
}
```

**Error Response (400 Bad Request - Duplikat)**:
```json
{
  "error": "Mahasiswa sudah mengambil mata kuliah ini di semester yang sama"
}
```

### 8.2 GET /api/v1/krs/mahasiswa/:mahasiswa_id
**Success Response (200 OK)**:
```json
{
  "message": "Data KRS berhasil diambil",
  "data": [
    {
      "krs_id": 500,
      "mahasiswa_id": 100,
      "kelas_id": 50,
      "tahun_akademik_id": 5,
      "status_persetujuan": "Disetujui",
      "disetujui_oleh_dosen_pa": true,
      "waktu_pengambilan": "2024-11-30T12:00:00Z"
    }
  ]
}
```

### 8.3 GET /api/v1/krs/detail/:mahasiswa_id/:tahun_akademik_id
**Success Response (200 OK)**:
```json
{
  "message": "Detail KRS berhasil diambil",
  "data": [
    {
      "krs_id": 500,
      "status_persetujuan": "Disetujui",
      "disetujui_oleh_dosen_pa": true,
      "waktu_pengambilan": "2024-11-30T12:00:00Z",
      "nama_kelas": "A",
      "kuota": 40,
      "kode_mk": "IF101",
      "nama_mk": "Algoritma Pemrograman",
      "sks": 3,
      "nama_dosen": "Dr. Budi Santoso",
      "nama_tahun": "Ganjil 2024/2025",
      "semester": "Ganjil"
    }
  ]
}
```

### 8.4 PUT /api/v1/krs/:id/approve (Dosen PA)
**Success Response (200 OK)**:
```json
{
  "message": "KRS berhasil disetujui"
}
```

**Error Response (404 Not Found)**:
```json
{
  "error": "KRS tidak ditemukan"
}
```

### 8.5 DELETE /api/v1/krs/:id (Drop KRS)
**Success Response (200 OK)**:
```json
{
  "message": "KRS berhasil dibatalkan"
}
```

---

## ✅ 9. ABSENSI API

### 9.1 POST /api/v1/mahasiswa/absensi
**Headers**: `Authorization: Bearer <token>`
**Content-Type**: `multipart/form-data`

**Form Data**:
- `krs_id`: 500
- `pertemuan_ke`: 1
- `status_kehadiran`: Hadir
- `latitude`: -6.200000
- `longitude`: 106.816666
- `akurasi_lokasi`: 10.5
- `catatan`: "Tepat waktu"
- `foto`: (file upload)

**Success Response (201 Created)**:
```json
{
  "code": 201,
  "message": "Absensi berhasil dicatat",
  "data": {
    "absensi_id": 1000,
    "krs_id": 500,
    "pertemuan_ke": 1,
    "tanggal": "2024-11-30",
    "status_kehadiran": "Hadir",
    "waktu_absen": "2024-11-30T09:15:00Z",
    "latitude": -6.200000,
    "longitude": 106.816666,
    "akurasi_lokasi": 10.5,
    "foto_url": "https://storage.example.com/absensi/1000.jpg",
    "catatan": "Tepat waktu",
    "created_at": "2024-11-30T09:15:00Z"
  }
}
```

**Error Response (400 Bad Request)**:
```json
{
  "code": 400,
  "message": "Validasi gagal",
  "error": "status_kehadiran harus salah satu dari: Hadir, Izin, Sakit, Alpha"
}
```

### 9.2 GET /api/v1/absensi/krs/:krs_id
**Success Response (200 OK)**:
```json
{
  "code": 200,
  "message": "Data absensi berhasil diambil",
  "data": [
    {
      "absensi_id": 1000,
      "krs_id": 500,
      "pertemuan_ke": 1,
      "tanggal": "2024-11-30",
      "status_kehadiran": "Hadir",
      "waktu_absen": "2024-11-30T09:15:00Z",
      "latitude": -6.200000,
      "longitude": 106.816666,
      "foto_url": "https://storage.example.com/absensi/1000.jpg",
      "mahasiswa_nama": "Rina Santoso",
      "mata_kuliah_nama": "Algoritma Pemrograman",
      "dosen_nama": "Dr. Budi Santoso"
    }
  ]
}
```

### 9.3 GET /api/v1/mahasiswa/absensi/stats?tahun_akademik_id=5
**Success Response (200 OK)**:
```json
{
  "code": 200,
  "message": "Statistik absensi berhasil diambil",
  "data": {
    "mahasiswa_id": 100,
    "mahasiswa_nama": "Rina Santoso",
    "tahun_akademik_id": 5,
    "total_pertemuan": 16,
    "total_hadir": 14,
    "total_izin": 1,
    "total_sakit": 1,
    "total_alpha": 0,
    "persentase_hadir": 87.5
  }
}
```

### 9.4 PUT /api/v1/dosen/absensi/:id (Dosen)
**Request Body**:
```json
{
  "status_kehadiran": "Sakit",
  "catatan": "Sakit demam, ada surat keterangan"
}
```

**Success Response (200 OK)**:
```json
{
  "code": 200,
  "message": "Absensi berhasil diupdate",
  "data": { ... }
}
```

---

## 📊 10. NILAI API

### 10.1 POST /api/v1/nilai/input (Dosen)
**Request Body**:
```json
{
  "krs_id": 500,
  "nilai_tugas": 85.5,
  "nilai_uts": 78.0,
  "nilai_uas": 88.5
}
```

**Success Response (200 OK)**:
```json
{
  "code": 200,
  "message": "Nilai berhasil disimpan",
  "data": null
}
```

**Error Response (400 Bad Request)**:
```json
{
  "code": 400,
  "message": "Data tidak valid",
  "error": "KRS tidak ditemukan"
}
```

### 10.2 GET /api/v1/nilai/khs/mahasiswa/:mahasiswa_id/semester/:tahun_akademik_id
**Success Response (200 OK)**:
```json
{
  "code": 200,
  "message": "Berhasil mengambil data KHS",
  "data": {
    "mahasiswa_id": 100,
    "nama_mahasiswa": "Rina Santoso",
    "nim": "12345678",
    "prodi": "Informatika",
    "tahun_akademik_id": 5,
    "semester": "Ganjil",
    "tahun": "Ganjil 2024/2025",
    "ips": 3.75,
    "total_sks": 21,
    "daftar_nilai": [
      {
        "krs_id": 500,
        "kode_mk": "IF101",
        "nama_mk": "Algoritma Pemrograman",
        "sks": 3,
        "nilai_tugas": 85.5,
        "nilai_uts": 78.0,
        "nilai_uas": 88.5,
        "nilai_akhir": 84.5,
        "nilai_huruf": "A",
        "nilai_indeks": 4.0,
        "sudah_diproses": true
      }
    ]
  }
}
```

---

## 💰 11. PEMBAYARAN & TAGIHAN API

### 11.1 POST /api/v1/tagihan (Admin)
**Request Body**:
```json
{
  "mahasiswa_id": 100,
  "tahun_akademik_id": 5,
  "jumlah_tagihan": 5000000,
  "deskripsi": "UKT Semester Ganjil 2024/2025",
  "tanggal_jatuh_tempo": "2024-08-30"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Tagihan berhasil dibuat",
  "data": {
    "tagihan_id": 1001,
    "mahasiswa_id": 100,
    "tahun_akademik_id": 5,
    "jumlah_tagihan": 5000000,
    "status_bayar": "Belum Lunas",
    "deskripsi": "UKT Semester Ganjil 2024/2025",
    "tanggal_jatuh_tempo": "2024-08-30"
  }
}
```

### 11.2 GET /api/v1/tagihan/mahasiswa/:mahasiswa_id
**Success Response (200 OK)**:
```json
{
  "message": "Data tagihan berhasil diambil",
  "data": [
    {
      "tagihan_id": 1001,
      "mahasiswa_id": 100,
      "tahun_akademik_id": 5,
      "jumlah_tagihan": 5000000,
      "status_bayar": "Lunas",
      "deskripsi": "UKT Semester Ganjil 2024/2025",
      "tanggal_jatuh_tempo": "2024-08-30"
    }
  ]
}
```

### 11.3 POST /api/v1/pembayaran (Admin)
**Request Body**:
```json
{
  "tagihan_id": 1001,
  "mahasiswa_id": 100,
  "jumlah_bayar": 5000000,
  "metode_bayar": "Transfer Bank",
  "bukti_bayar": "https://storage.example.com/bukti/001.jpg"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Pembayaran berhasil dicatat",
  "data": {
    "pembayaran_id": 5001,
    "tagihan_id": 1001,
    "mahasiswa_id": 100,
    "jumlah_bayar": 5000000,
    "tanggal_bayar": "2024-11-30",
    "metode_bayar": "Transfer Bank",
    "bukti_bayar": "https://storage.example.com/bukti/001.jpg"
  }
}
```

---

## 📰 12. BERITA API

### 12.1 POST /api/v1/berita (Admin)
**Request Body**:
```json
{
  "judul": "Pengumuman Libur Semester",
  "konten": "Diberitahukan kepada seluruh mahasiswa bahwa...",
  "kategori": "Pengumuman",
  "gambar_url": "https://example.com/image.jpg",
  "is_published": true
}
```

**Success Response (201 Created)**:
```json
{
  "code": 201,
  "message": "Berita berhasil dibuat",
  "data": null
}
```

### 12.2 GET /api/v1/berita?q=libur
**Success Response (200 OK)**:
```json
{
  "code": 200,
  "message": "Berhasil mengambil data berita",
  "data": [
    {
      "id": 1,
      "judul": "Pengumuman Libur Semester",
      "konten": "Diberitahukan kepada seluruh mahasiswa bahwa...",
      "penulis": "Admin Akademik",
      "kategori": "Pengumuman",
      "gambar_url": "https://example.com/image.jpg",
      "is_published": true,
      "tanggal_terbit": "2024-12-20T08:00:00Z",
      "created_at": "2024-12-19T10:00:00Z"
    }
  ]
}
```

### 12.3 GET /api/v1/berita/:id
**Success Response (200 OK)**:
```json
{
  "code": 200,
  "message": "Berhasil mengambil detail berita",
  "data": {
    "id": 1,
    "judul": "Pengumuman Libur Semester",
    "konten": "Diberitahukan kepada seluruh mahasiswa bahwa...",
    "penulis": "Admin Akademik",
    "kategori": "Pengumuman",
    "gambar_url": "https://example.com/image.jpg",
    "is_published": true,
    "tanggal_terbit": "2024-12-20T08:00:00Z",
    "created_at": "2024-12-19T10:00:00Z"
  }
}
```

### 12.4 PUT /api/v1/berita/:id (Admin)
**Request Body**:
```json
{
  "judul": "Revisi Pengumuman Libur",
  "konten": "Update: Ada perubahan jadwal...",
  "is_published": false
}
```

**Success Response (200 OK)**:
```json
{
  "code": 200,
  "message": "Berita berhasil diupdate",
  "data": null
}
```

### 12.5 DELETE /api/v1/berita/:id (Admin)
**Success Response (200 OK)**:
```json
{
  "code": 200,
  "message": "Berita berhasil dihapus",
  "data": null
}
```

---

## 📚 13. TUGAS API

### 13.1 POST /api/v1/dosen/tugas (Dosen)
**Request Body**:
```json
{
  "kelas_id": 50,
  "judul": "Tugas 1: Sorting Algorithm",
  "deskripsi": "Implementasikan bubble sort dan quick sort",
  "deadline": "2024-12-15T23:59:00Z",
  "jenis": "Tugas",
  "file_soal": "https://storage.example.com/soal/tugas1.pdf"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Tugas berhasil dibuat",
  "data": {
    "tugas_id": 100,
    "kelas_id": 50,
    "judul": "Tugas 1: Sorting Algorithm",
    "deskripsi": "Implementasikan bubble sort dan quick sort",
    "deadline": "2024-12-15T23:59:00Z",
    "jenis": "Tugas",
    "file_soal": "https://storage.example.com/soal/tugas1.pdf"
  }
}
```

### 13.2 GET /api/v1/tugas/kelas/:kelas_id
**Success Response (200 OK)**:
```json
{
  "message": "Data tugas berhasil diambil",
  "data": [
    {
      "tugas_id": 100,
      "kelas_id": 50,
      "judul": "Tugas 1: Sorting Algorithm",
      "deskripsi": "Implementasikan bubble sort dan quick sort",
      "deadline": "2024-12-15T23:59:00Z",
      "jenis": "Tugas",
      "file_soal": "https://storage.example.com/soal/tugas1.pdf"
    }
  ]
}
```

### 13.3 POST /api/v1/mahasiswa/tugas/:id/submit (Mahasiswa)
**Request Body**:
```json
{
  "file_tugas": "https://storage.example.com/tugas/submission_001.pdf",
  "catatan": "Tugas sudah dikerjakan dengan baik"
}
```

**Success Response (201 Created)**:
```json
{
  "message": "Tugas berhasil dikumpulkan",
  "data": {
    "submission_id": 500,
    "tugas_id": 100,
    "mahasiswa_id": 100,
    "file_tugas": "https://storage.example.com/tugas/submission_001.pdf",
    "catatan": "Tugas sudah dikerjakan dengan baik",
    "waktu_submit": "2024-12-10T20:30:00Z",
    "nilai": null,
    "komentar_dosen": null
  }
}
```

**Error Response (400 Bad Request - Terlambat)**:
```json
{
  "error": "Waktu pengumpulan sudah lewat"
}
```

### 13.4 PUT /api/v1/dosen/tugas/submission/:id/grade (Dosen)
**Request Body**:
```json
{
  "nilai": 85.5,
  "komentar_dosen": "Bagus, tapi perhatikan efisiensi algoritma"
}
```

**Success Response (200 OK)**:
```json
{
  "message": "Nilai berhasil diberikan",
  "data": {
    "submission_id": 500,
    "nilai": 85.5,
    "komentar_dosen": "Bagus, tapi perhatikan efisiensi algoritma"
  }
}
```

---

## 🔧 14. COMMON ERROR RESPONSES

### 401 Unauthorized (Token Invalid/Expired)
```json
{
  "error": "Token tidak valid atau sudah kadaluarsa"
}
```

### 403 Forbidden (Insufficient Role)
```json
{
  "error": "Akses ditolak: Memerlukan role admin"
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
  "error": "Terjadi kesalahan pada server"
}
```

---

## 📌 CATATAN PENTING

1. **Authorization Header**: Hampir semua endpoint memerlukan header `Authorization: Bearer <token>` kecuali:
   - POST `/api/v1/auth/login`
   - POST `/api/v1/auth/register/mahasiswa`
   - POST `/api/v1/auth/register/dosen`
   - GET `/api/v1/berita` (public)
   - GET `/api/v1/berita/:id` (public)

2. **Role-Based Access**:
   - **Admin**: Full access ke semua endpoint CRUD
   - **Dosen**: Read access + kelola tugas, nilai, absensi, approve KRS
   - **Mahasiswa**: Read access + kelola KRS sendiri, submit tugas, absensi

3. **Pagination**: Endpoint yang mengembalikan list biasanya support query params:
   - `page`: Nomor halaman (default: 1)
   - `limit`: Jumlah data per halaman (default: 10, max: 100)
   - `q`: Search query

4. **Date Format**: Semua tanggal menggunakan ISO 8601 format (RFC3339)
   - Contoh: `2024-11-30T12:00:00Z`

5. **Field Optional**: Field dengan suffix `omitempty` dalam JSON tag bersifat optional
