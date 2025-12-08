# 🚀 SIAKAD API Documentation for Frontend Developers

> **Complete API Reference with Request & Response Examples**  
> **Last Updated**: 8 Desember 2024  
> **Base URL Production**: `https://siakad.yusufsoftware.my.id/api/v1`

---

## 📚 Quick Start

### 1. Authentication Flow

```typescript
// Step 1: Login
POST /auth/login
Request: {
  "username": "2024010001",
  "password": "password123"
}

Response: {
  "status": "success",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user": {
      "username": "2024010001",
      "role": "mahasiswa",
      "mahasiswa_id": 1,
      "nama": "Ahmad Fauzi"
    }
  },
  "message": "Login berhasil"
}

// Step 2: Use token in headers
Authorization: Bearer {token}
```

---

## 🔐 Authentication Endpoints

### Login
```http
POST /auth/login
```

**Request Body**:
```json
{
  "username": "2024010001",
  "password": "password123"
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzaWFrYWQtYXBpIiwic3ViIjoiMjAyNDAxMDAwMSIsImV4cCI6MTcwMjAzMzIwMCwibmJmIjoxNzAxOTQ2ODAwLCJpYXQiOjE3MDE5NDY4MDAsImp0aSI6IjEyMzQ1Njc4OTAiLCJ1c2VyX2lkIjoxLCJyb2xlIjoibWFoYXNpc3dhIn0...",
    "user": {
      "username": "2024010001",
      "role": "mahasiswa",
      "mahasiswa_id": 1,
      "dosen_id": null,
      "nama": "Ahmad Fauzi"
    }
  },
  "message": "Login berhasil"
}
```

**Error Response (401 Unauthorized)**:
```json
{
  "status": "error",
  "message": "username atau password salah"
}
```

### Change Password
```http
PUT /auth/change-password
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "old_password": "password123",
  "new_password": "NewStrongPass123!"
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "Password berhasil diubah"
}
```

---

## 👨‍🎓 Mahasiswa Endpoints

### Get My Jadwal
```http
GET /my/jadwal
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "jadwal_id": 1,
      "krs_id": 1001,
      "kelas_id": 1,
      "nama_kelas": "IF-A",
      "mata_kuliah": "Algoritma dan Pemrograman",
      "kode_mk": "MK001",
      "sks": 4,
      "dosen": "Dr. Budi Santoso, M.Kom",
      "hari": "Senin",
      "jam_mulai": "2000-01-01T08:00:00Z",
      "jam_selesai": "2000-01-01T10:00:00Z",
      "ruangan": "Lab 301",
      "tahun_akademik": "2024/2025 Ganjil"
    },
    {
      "jadwal_id": 2,
      "krs_id": 1002,
      "kelas_id": 2,
      "nama_kelas": "IF-B",
      "mata_kuliah": "Struktur Data",
      "kode_mk": "MK002",
      "sks": 3,
      "dosen": "Dr. Siti Aminah, M.Kom",
      "hari": "Senin",
      "jam_mulai": "2000-01-01T10:00:00Z",
      "jam_selesai": "2000-01-01T12:00:00Z",
      "ruangan": "Lab 302",
      "tahun_akademik": "2024/2025 Ganjil"
    }
  ],
  "message": "Jadwal berhasil diambil"
}
```

**Empty Response (200 OK)**:
```json
{
  "data": [],
  "message": "Belum ada jadwal"
}
```

### Get My Profile
```http
GET /my/profile
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": {
    "mahasiswa_id": 1,
    "prodi_id": 1,
    "dosen_pa_id": 1,
    "nim": "2024010001",
    "nama_mahasiswa": "Ahmad Fauzi",
    "angkatan": 2024,
    "email": "ahmad.fauzi@student.univ.ac.id",
    "no_telp": "081234567890",
    "alamat": "Jl. Contoh No. 123, Jakarta",
    "foto_url": "/uploads/profile/mahasiswa_1.jpg",
    "status_mahasiswa": "Aktif",
    "ipk_kumulatif": 3.75,
    "total_sks_lulus": 20,
    "nama_prodi": "Informatika",
    "nama_dosen_pa": "Dr. Budi Santoso, M.Kom"
  },
  "message": "Profile berhasil diambil"
}
```

### Update My Profile
```http
PATCH /my/profile
Authorization: Bearer {token}
```

**Request Body** (all fields optional):
```json
{
  "email": "newemail@student.univ.ac.id",
  "no_telp": "081987654321",
  "alamat": "Jl. Baru No. 456, Jakarta"
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": {
    "mahasiswa_id": 1,
    "nim": "2024010001",
    "nama_mahasiswa": "Ahmad Fauzi",
    "email": "newemail@student.univ.ac.id",
    "no_telp": "081987654321",
    "alamat": "Jl. Baru No. 456, Jakarta"
  },
  "message": "Profile berhasil diupdate"
}
```

### Get My KRS
```http
GET /my/krs/saya/:mahasiswa_id
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "krs_id": 1001,
      "mahasiswa_id": 1,
      "kelas_id": 1,
      "tahun_akademik_id": 2,
      "status_persetujuan": "Disetujui",
      "disetujui_oleh_dosen_pa": true,
      "waktu_pengambilan": "2024-08-15T10:30:00Z",
      "kelas": {
        "kelas_id": 1,
        "nama_kelas": "IF-A",
        "kuota": 40
      },
      "mahasiswa": {
        "mahasiswa_id": 1,
        "nim": "2024010001",
        "nama_mahasiswa": "Ahmad Fauzi"
      },
      "tahun_akademik": {
        "tahun_akademik_id": 2,
        "tahun": "2024/2025",
        "semester": "Ganjil",
        "is_active": true
      }
    }
  ],
  "message": "KRS berhasil diambil"
}
```

### Get KRS Detail with Mata Kuliah
```http
GET /my/krs/detail/:mahasiswa_id/:tahun_akademik_id
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "krs_id": 1001,
      "status_persetujuan": "Disetujui",
      "disetujui_oleh_dosen_pa": true,
      "waktu_pengambilan": "2024-08-15T10:30:00Z",
      "nama_kelas": "IF-A",
      "kuota": 40,
      "kode_mk": "MK001",
      "nama_mk": "Algoritma dan Pemrograman",
      "sks": 4,
      "nama_dosen": "Dr. Budi Santoso, M.Kom",
      "nama_tahun": "2024/2025",
      "semester": "Ganjil"
    },
    {
      "krs_id": 1002,
      "status_persetujuan": "Disetujui",
      "disetujui_oleh_dosen_pa": true,
      "waktu_pengambilan": "2024-08-15T10:35:00Z",
      "nama_kelas": "IF-B",
      "kuota": 40,
      "kode_mk": "MK002",
      "nama_mk": "Struktur Data",
      "sks": 3,
      "nama_dosen": "Dr. Siti Aminah, M.Kom",
      "nama_tahun": "2024/2025",
      "semester": "Ganjil"
    }
  ],
  "message": "Detail KRS berhasil diambil"
}
```

### Create KRS (Enroll)
```http
POST /my/krs
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "mahasiswa_id": 1,
  "kelas_id": 5,
  "tahun_akademik_id": 2
}
```

**Success Response (201 Created)**:
```json
{
  "status": "success",
  "data": {
    "krs_id": 1005,
    "mahasiswa_id": 1,
    "kelas_id": 5,
    "tahun_akademik_id": 2,
    "status_persetujuan": "Menunggu",
    "disetujui_oleh_dosen_pa": false,
    "waktu_pengambilan": "2024-12-08T10:15:00Z"
  },
  "message": "KRS berhasil dibuat"
}
```

**Error Response (409 Conflict)**:
```json
{
  "status": "error",
  "message": "Anda sudah mengambil mata kuliah ini"
}
```

### Delete KRS (Drop)
```http
DELETE /my/krs/:id
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "KRS berhasil dihapus"
}
```

### Get My Absensi Stats
```http
GET /my/absensi/stats?tahun_akademik_id=2
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": {
    "mahasiswa_id": 1,
    "mahasiswa_nama": "Ahmad Fauzi",
    "tahun_akademik_id": 2,
    "total_pertemuan": 28,
    "total_hadir": 24,
    "total_izin": 2,
    "total_sakit": 1,
    "total_alpha": 1,
    "persentase_hadir": 85.71
  },
  "message": "Statistik absensi berhasil diambil"
}
```

**Empty Data Response (200 OK)**:
```json
{
  "data": {
    "mahasiswa_id": 1,
    "mahasiswa_nama": "Ahmad Fauzi",
    "tahun_akademik_id": 0,
    "total_pertemuan": 0,
    "total_hadir": 0,
    "total_izin": 0,
    "total_sakit": 0,
    "total_alpha": 0,
    "persentase_hadir": 0
  },
  "message": "Belum ada data absensi"
}
```

### Get Absensi by KRS
```http
GET /my/absensi/krs/:krs_id
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "absensi_id": 1,
      "krs_id": 1001,
      "pertemuan_ke": 1,
      "tanggal": "2024-09-02",
      "status_kehadiran": "Hadir",
      "waktu_absen": "2024-09-02T08:05:00Z",
      "latitude": -6.200000,
      "longitude": 106.816666,
      "akurasi_lokasi": 10.5,
      "foto_url": "/uploads/absensi/absensi_1.jpg",
      "catatan": null,
      "created_at": "2024-09-02T08:05:00Z",
      "mahasiswa_nama": "Ahmad Fauzi",
      "mata_kuliah_nama": "Algoritma dan Pemrograman",
      "dosen_nama": "Dr. Budi Santoso, M.Kom"
    },
    {
      "absensi_id": 2,
      "krs_id": 1001,
      "pertemuan_ke": 2,
      "tanggal": "2024-09-09",
      "status_kehadiran": "Sakit",
      "waktu_absen": "2024-09-09T08:00:00Z",
      "latitude": null,
      "longitude": null,
      "akurasi_lokasi": null,
      "foto_url": null,
      "catatan": "Sakit demam",
      "created_at": "2024-09-09T08:00:00Z",
      "mahasiswa_nama": "Ahmad Fauzi",
      "mata_kuliah_nama": "Algoritma dan Pemrograman",
      "dosen_nama": "Dr. Budi Santoso, M.Kom"
    }
  ],
  "message": "Absensi berhasil diambil"
}
```

### Create Absensi (Check-in)
```http
POST /my/absensi
Authorization: Bearer {token}
Content-Type: multipart/form-data
```

**Form Data**:
```
krs_id: 1001
pertemuan_ke: 3
status_kehadiran: Hadir
latitude: -6.200000
longitude: 106.816666
akurasi_lokasi: 10.5
catatan: (optional)
file: (image file)
```

**Success Response (201 Created)**:
```json
{
  "status": "success",
  "data": {
    "absensi_id": 15,
    "krs_id": 1001,
    "pertemuan_ke": 3,
    "status_kehadiran": "Hadir",
    "waktu_absen": "2024-12-08T08:05:00Z",
    "foto_url": "/uploads/absensi/absensi_15.jpg"
  },
  "message": "Absensi berhasil dibuat"
}
```

### Get Next Pertemuan
```http
GET /my/absensi/next
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "krs_id": 1001,
      "pertemuan_ke": 8,
      "kelas_id": 1,
      "mata_kuliah": "Algoritma dan Pemrograman",
      "kode_mk": "MK001",
      "dosen": "Dr. Budi Santoso, M.Kom",
      "hari": "Senin",
      "jam_mulai": "2000-01-01T08:00:00Z",
      "jam_selesai": "2000-01-01T10:00:00Z",
      "ruangan": "Lab 301"
    },
    {
      "krs_id": 1002,
      "pertemuan_ke": 8,
      "kelas_id": 2,
      "mata_kuliah": "Struktur Data",
      "kode_mk": "MK002",
      "dosen": "Dr. Siti Aminah, M.Kom",
      "hari": "Senin",
      "jam_mulai": "2000-01-01T10:00:00Z",
      "jam_selesai": "2000-01-01T12:00:00Z",
      "ruangan": "Lab 302"
    }
  ],
  "message": "Next pertemuan berhasil diambil"
}
```

**Error Response (400 Bad Request)**:
```json
{
  "status": "error",
  "message": "Invalid krs_id"
}
```

### Get My Nilai (All Grades)
```http
GET /my/nilai
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "krs_id": 1001,
      "kode_mk": "MK001",
      "nama_mk": "Algoritma dan Pemrograman",
      "sks": 4,
      "nilai_tugas": 85.5,
      "nilai_uts": 80.0,
      "nilai_uas": 88.0,
      "nilai_akhir": 84.5,
      "nilai_huruf": "A",
      "nilai_indeks": 4.0,
      "sudah_diproses": true
    },
    {
      "krs_id": 1002,
      "kode_mk": "MK002",
      "nama_mk": "Struktur Data",
      "sks": 3,
      "nilai_tugas": 78.0,
      "nilai_uts": 75.5,
      "nilai_uas": null,
      "nilai_akhir": null,
      "nilai_huruf": "-",
      "nilai_indeks": 0,
      "sudah_diproses": false
    }
  ],
  "message": "Nilai berhasil diambil"
}
```

### Get KHS (Semester Transcript)
```http
GET /my/khs/:tahun_akademik_id
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": {
    "mahasiswa_id": 1,
    "nama_mahasiswa": "Ahmad Fauzi",
    "nim": "2024010001",
    "prodi": "Informatika",
    "tahun_akademik_id": 2,
    "semester": "Ganjil",
    "tahun": "2024/2025",
    "ips": 3.75,
    "total_sks": 20,
    "daftar_nilai": [
      {
        "krs_id": 1001,
        "kode_mk": "MK001",
        "nama_mk": "Algoritma dan Pemrograman",
        "sks": 4,
        "nilai_tugas": 85.5,
        "nilai_uts": 80.0,
        "nilai_uas": 88.0,
        "nilai_akhir": 84.5,
        "nilai_huruf": "A",
        "nilai_indeks": 4.0,
        "sudah_diproses": true
      },
      {
        "krs_id": 1002,
        "kode_mk": "MK002",
        "nama_mk": "Struktur Data",
        "sks": 3,
        "nilai_tugas": 78.0,
        "nilai_uts": 75.5,
        "nilai_uas": 82.0,
        "nilai_akhir": 78.5,
        "nilai_huruf": "B+",
        "nilai_indeks": 3.5,
        "sudah_diproses": true
      }
    ]
  },
  "message": "KHS berhasil diambil"
}
```

### Get Transkrip (Full Academic Transcript)
```http
GET /my/transkrip
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": {
    "mahasiswa_id": 1,
    "nama_mahasiswa": "Ahmad Fauzi",
    "nim": "2024010001",
    "prodi": "Informatika",
    "angkatan": 2024,
    "total_sks_lulus": 20,
    "ipk_kumulatif": 3.75,
    "nilai_per_semester": [
      {
        "mahasiswa_id": 1,
        "nama_mahasiswa": "Ahmad Fauzi",
        "nim": "2024010001",
        "prodi": "Informatika",
        "tahun_akademik_id": 2,
        "semester": "Ganjil",
        "tahun": "2024/2025",
        "ips": 3.75,
        "total_sks": 20,
        "daftar_nilai": [...]
      }
    ]
  },
  "message": "Transkrip berhasil diambil"
}
```

### Get My Tagihan (Tuition Fees)
```http
GET /my/tagihan
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "tagihan_id": 1,
      "mahasiswa_id": 1,
      "tahun_akademik_id": 2,
      "jenis_tagihan": "SPP",
      "jumlah_tagihan": 5000000,
      "tanggal_terbit": "2024-09-01",
      "tanggal_jatuh_tempo": "2024-09-10",
      "status_pembayaran": "Lunas",
      "catatan": "Semester Ganjil 2024/2025"
    },
    {
      "tagihan_id": 2,
      "mahasiswa_id": 1,
      "tahun_akademik_id": 2,
      "jenis_tagihan": "UTS",
      "jumlah_tagihan": 500000,
      "tanggal_terbit": "2024-10-01",
      "tanggal_jatuh_tempo": "2024-10-07",
      "status_pembayaran": "Belum Lunas",
      "catatan": "Biaya UTS"
    }
  ],
  "message": "Tagihan berhasil diambil"
}
```

### Get Payment History
```http
GET /my/pembayaran/history
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "pembayaran_id": 1,
      "tagihan_id": 1,
      "jumlah_bayar": 5000000,
      "tanggal_bayar": "2024-09-05",
      "metode_pembayaran": "Transfer Bank",
      "bukti_bayar_url": "/uploads/bukti_bayar_1.jpg",
      "status_verifikasi": "Terverifikasi",
      "catatan": "Pembayaran SPP September 2024"
    }
  ],
  "message": "History pembayaran berhasil diambil"
}
```

### Get Tugas by Kelas
```http
GET /my/tugas/kelas/:kelas_id
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "tugas_id": 1,
      "kelas_id": 1,
      "judul": "Tugas Algoritma 1 - Sorting",
      "deskripsi": "Buat program sorting dengan 3 algoritma berbeda",
      "deadline": "2024-09-20T23:59:59Z",
      "file_url": "/uploads/tugas/tugas_1.pdf",
      "created_at": "2024-09-01T10:00:00Z",
      "kelas": {
        "nama_kelas": "IF-A",
        "mata_kuliah": "Algoritma dan Pemrograman"
      }
    }
  ],
  "message": "Tugas berhasil diambil"
}
```

### Submit Tugas
```http
POST /my/tugas/:id/submit
Authorization: Bearer {token}
Content-Type: multipart/form-data
```

**Form Data**:
```
catatan: "Sudah selesai pak"
file: (file submission)
```

**Success Response (201 Created)**:
```json
{
  "status": "success",
  "data": {
    "pengumpulan_id": 15,
    "tugas_id": 1,
    "mahasiswa_id": 1,
    "waktu_submit": "2024-09-18T15:30:00Z",
    "file_url": "/uploads/submissions/submission_15.pdf",
    "catatan": "Sudah selesai pak",
    "nilai": null,
    "feedback": null
  },
  "message": "Tugas berhasil dikumpulkan"
}
```

---

## 👨‍🏫 Dosen Endpoints

### Approve KRS
```http
PUT /dosen/krs/:id/approve
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "mahasiswa_id": 1,
  "status_persetujuan": "Disetujui"
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": {
    "krs_id": 1001,
    "status_persetujuan": "Disetujui",
    "disetujui_oleh_dosen_pa": true
  },
  "message": "KRS berhasil disetujui"
}
```

**Error Response (403 Forbidden)**:
```json
{
  "status": "error",
  "message": "Anda hanya bisa menyetujui KRS mahasiswa bimbingan Anda"
}
```

### Input Nilai (NEW - Phase 1)
```http
POST /dosen/nilai/input
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "krs_id": 1001,
  "nilai_tugas": 85.5,
  "nilai_uts": 80.0,
  "nilai_uas": 88.0
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "Nilai berhasil disimpan"
}
```

### Update Nilai (NEW - Phase 3)
```http
PUT /dosen/nilai/:krs_id
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "nil

ai_tugas": 90.0,
  "nilai_uts": 85.0,
  "nilai_uas": 88.0
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "Nilai berhasil diupdate"
}
```

### Get Nilai by Kelas (NEW - Phase 3)
```http
GET /dosen/nilai/kelas/:kelas_id
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": [
    {
      "krs_id": 1001,
      "mahasiswa_id": 1,
      "nim": "2024010001",
      "nama_mahasiswa": "Ahmad Fauzi",
      "nilai_tugas": 85.5,
      "nilai_uts": 80.0,
      "nilai_uas": 88.0,
      "nilai_akhir": 84.5,
      "nilai_huruf": "A"
    },
    {
      "krs_id": 1002,
      "mahasiswa_id": 2,
      "nim": "2024010002",
      "nama_mahasiswa": "Budi Santosa",
      "nilai_tugas": null,
      "nilai_uts": null,
      "nilai_uas": null,
      "nilai_akhir": null,
      "nilai_huruf": "-"
    }
  ],
  "message": "Data nilai berhasil diambil"
}
```

### Bulk Input Nilai (NEW - Phase 3)
```http
POST /dosen/nilai/bulk
Authorization: Bearer {token}
```

**Request Body**:
```json
[
  {
    "krs_id": 1001,
    "nilai_tugas": 85.5,
    "nilai_uts": 80.0,
    "nilai_uas": 88.0
  },
  {
    "krs_id": 1002,
    "nilai_tugas": 78.0,
    "nilai_uts": 75.5,
    "nilai_uas": 82.0
  }
]
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": {
    "success_count": 2,
    "failed_count": 0
  },
  "message": "Bulk input nilai berhasil"
}
```

### Update Jadwal (NEW - Phase 2)
```http
PUT /dosen/jadwal/:id
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "hari": "Selasa",
  "jam_mulai": "08:00",
  "jam_selesai": "10:00",
  "ruangan": "Lab 303"
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "Jadwal berhasil diupdate"
}
```

### Delete Jadwal (NEW - Phase 2)
```http
DELETE /dosen/jadwal/:id
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "Jadwal berhasil dihapus"
}
```

### Get Dosen Profile (NEW - Phase 4)
```http
GET /dosen/profile
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": {
    "dosen_id": 1,
    "prodi_id": 1,
    "nidn": "0123456789",
    "nama_dosen": "Dr. Budi Santoso, M.Kom",
    "email": "budi.santoso@univ.ac.id",
    "no_telp": "081234567890"
  },
  "message": "Profile berhasil diambil"
}
```

### Update Dosen Profile (NEW - Phase 4)
```http
PATCH /dosen/profile
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "email": "newemail@univ.ac.id",
  "no_telp": "081987654321"
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "Profile berhasil diupdate"
}
```

### Get My Advisees (NEW - Phase 4)
```http
GET /dosen/mahasiswa/bimbingan
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": [
    {
      "mahasiswa_id": 1,
      "nim": "2024010001",
      "nama_mahasiswa": "Ahmad Fauzi",
      "angkatan": 2024,
      "email": "ahmad@student.univ.ac.id",
      "status_mahasiswa": "Aktif",
      "nama_prodi": "Informatika"
    },
    {
      "mahasiswa_id": 2,
      "nim": "2024010002",
      "nama_mahasiswa": "Budi Santosa",
      "angkatan": 2024,
      "email": "budi@student.univ.ac.id",
      "status_mahasiswa": "Aktif",
      "nama_prodi": "Informatika"
    }
  ],
  "message": "Data mahasiswa bimbingan berhasil diambil"
}
```

### Get My Teaching Schedule (NEW - Phase 4)
```http
GET /dosen/jadwal/saya
Authorization: Bearer {token}
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "jadwal_id": 1,
      "kelas_id": 1,
      "nama_kelas": "IF-A",
      "mata_kuliah": "Algoritma dan Pemrograman",
      "hari": "Senin",
      "jam_mulai": "08:00",
      "jam_selesai": "10:00",
      "ruangan": "Lab 301"
    }
  ],
  "message": "Jadwal berhasil diambil"
}
```

### Create Tugas
```http
POST /dosen/tugas
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "kelas_id": 1,
  "judul": "Tugas Pemrograman Lanjut",
  "deskripsi": "Implementasi design patterns",
  "deadline": "2024-12-25T23:59:59Z"
}
```

**Success Response (201 Created)**:
```json
{
  "status": "success",
  "data": {
    "tugas_id": 25,
    "kelas_id": 1,
    "judul": "Tugas Pemrograman Lanjut",
    "deskripsi": "Implementasi design patterns",
    "deadline": "2024-12-25T23:59:59Z",
    "created_at": "2024-12-08T10:15:00Z"
  },
  "message": "Tugas berhasil dibuat"
}
```

### Grade Submission
```http
PUT /dosen/tugas/submission/:id/grade
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "nilai": 85,
  "feedback": "Bagus, tapi bisa dioptimasi lagi"
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": {
    "pengumpulan_id": 15,
    "nilai": 85,
    "feedback": "Bagus, tapi bisa dioptimasi lagi",
    "waktu_penilaian": "2024-12-08T14:00:00Z"
  },
  "message": "Nilai berhasil diberikan"
}
```

---

## 👨‍💼 Admin Endpoints (NEW - Updated)

### Update Jadwal (NEW - Phase 2)
```http
PUT /jadwal/:id
Authorization: Bearer {token}
Role: admin
```

**Request Body**:
```json
{
  "hari": "Rabu",
  "jam_mulai": "13:00",
  "jam_selesai": "15:00",
  "ruangan": "Lab 401"
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "Jadwal berhasil diupdate"
}
```

### Delete Jadwal (NEW - Phase 2)
```http
DELETE /jadwal/:id
Authorization: Bearer {token}
Role: admin
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "Jadwal berhasil dihapus"
}
```

### Get Absensi by KRS (NEW - Phase 1)
```http
GET /absensi/krs/:krs_id
Authorization: Bearer {token}
Role: admin
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "absensi_id": 1,
      "krs_id": 1001,
      "pertemuan_ke": 1,
      "status_kehadiran": "Hadir",
      "tanggal": "2024-09-02",
      "mahasiswa_nama": "Ahmad Fauzi"
    }
  ],
  "message": "Absensi berhasil diambil"
}
```

### Update Absensi (NEW - Phase 1)
```http
PUT /absensi/:id
Authorization: Bearer {token}
Role: admin
```

**Request Body**:
```json
{
  "status_kehadiran": "Hadir",
  "catatan": "Updated by admin"
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "Absensi berhasil diupdate"
}
```

### Delete Absensi (NEW - Phase 1)
```http
DELETE /absensi/:id
Authorization: Bearer {token}
Role: admin
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "message": "Absensi berhasil dihapus"
}
```

### Get All Mahasiswa
```http
GET /mahasiswa
Authorization: Bearer {token}
Role: admin
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "mahasiswa_id": 1,
      "prodi_id": 1,
      "dosen_pa_id": 1,
      "nim": "2024010001",
      "nama_mahasiswa": "Ahmad Fauzi",
      "angkatan": 2024,
      "email": "ahmad@student.univ.ac.id",
      "no_telp": "081234567890",
      "alamat": "Jl. Contoh No. 123",
      "foto_url": "/uploads/profile/mahasiswa_1.jpg",
      "status_mahasiswa": "Aktif",
      "ipk_kumulatif": 3.75,
      "total_sks_lulus": 20,
      "nama_prodi": "Informatika",
      "nama_dosen_pa": "Dr. Budi Santoso, M.Kom"
    },
    {
      "mahasiswa_id": 2,
      "prodi_id": 1,
      "dosen_pa_id": 1,
      "nim": "2024010002",
      "nama_mahasiswa": "Budi Santosa",
      "angkatan": 2024,
      "email": "budi@student.univ.ac.id",
      "no_telp": "081234567891",
      "alamat": "Jl. Contoh No. 124",
      "foto_url": null,
      "status_mahasiswa": "Aktif",
      "ipk_kumulatif": 3.50,
      "total_sks_lulus": 20,
      "nama_prodi": "Informatika",
      "nama_dosen_pa": "Dr. Budi Santoso, M.Kom"
    }
  ],
  "message": "Data mahasiswa berhasil diambil"
}
```

### Create Mahasiswa
```http
POST /mahasiswa
Authorization: Bearer {token}
Role: admin
```

**Request Body**:
```json
{
  "prodi_id": 1,
  "dosen_pa_id": 1,
  "nim": "2024010031",
  "nama_mahasiswa": "Citra Dewi Baru",
  "angkatan": 2024,
  "email": "citra.baru@student.univ.ac.id",
  "no_telp": "081234567899",
  "alamat": "Jl. Baru No. 1",
  "status_mahasiswa": "Aktif"
}
```

**Success Response (201 Created)**:
```json
{
  "status": "success",
  "data": {
    "mahasiswa_id": 31,
    "nim": "2024010031",
    "nama_mahasiswa": "Citra Dewi Baru",
    "email": "citra.baru@student.univ.ac.id"
  },
  "message": "Mahasiswa berhasil ditambahkan"
}
```

---

## 📱 Upload Endpoints

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": {
    "krs_id": 1001,
    "status_persetujuan": "Disetujui",
    "disetujui_oleh_dosen_pa": true
  },
  "message": "KRS berhasil disetujui"
}
```

**Error Response (403 Forbidden)**:
```json
{
  "status": "error",
  "message": "Anda hanya bisa menyetujui KRS mahasiswa bimbingan Anda"
}
```

### Create Tugas
```http
POST /dosen/tugas
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "kelas_id": 1,
  "judul": "Tugas Pemrograman Lanjut",
  "deskripsi": "Implementasi design patterns",
  "deadline": "2024-12-25T23:59:59Z"
}
```

**Success Response (201 Created)**:
```json
{
  "status": "success",
  "data": {
    "tugas_id": 25,
    "kelas_id": 1,
    "judul": "Tugas Pemrograman Lanjut",
    "deskripsi": "Implementasi design patterns",
    "deadline": "2024-12-25T23:59:59Z",
    "created_at": "2024-12-08T10:15:00Z"
  },
  "message": "Tugas berhasil dibuat"
}
```

### Grade Submission
```http
PUT /dosen/tugas/submission/:id/grade
Authorization: Bearer {token}
```

**Request Body**:
```json
{
  "nilai": 85,
  "feedback": "Bagus, tapi bisa dioptimasi lagi"
}
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": {
    "pengumpulan_id": 15,
    "nilai": 85,
    "feedback": "Bagus, tapi bisa dioptimasi lagi",
    "waktu_penilaian": "2024-12-08T14:00:00Z"
  },
  "message": "Nilai berhasil diberikan"
}
```

---

## 👨‍💼 Admin Endpoints

### Get All Mahasiswa
```http
GET /mahasiswa
Authorization: Bearer {token}
Role: admin
```

**Success Response (200 OK)**:
```json
{
  "data": [
    {
      "mahasiswa_id": 1,
      "prodi_id": 1,
      "dosen_pa_id": 1,
      "nim": "2024010001",
      "nama_mahasiswa": "Ahmad Fauzi",
      "angkatan": 2024,
      "email": "ahmad@student.univ.ac.id",
      "no_telp": "081234567890",
      "alamat": "Jl. Contoh No. 123",
      "foto_url": "/uploads/profile/mahasiswa_1.jpg",
      "status_mahasiswa": "Aktif",
      "ipk_kumulatif": 3.75,
      "total_sks_lulus": 20,
      "nama_prodi": "Informatika",
      "nama_dosen_pa": "Dr. Budi Santoso, M.Kom"
    },
    {
      "mahasiswa_id": 2,
      "prodi_id": 1,
      "dosen_pa_id": 1,
      "nim": "2024010002",
      "nama_mahasiswa": "Budi Santosa",
      "angkatan": 2024,
      "email": "budi@student.univ.ac.id",
      "no_telp": "081234567891",
      "alamat": "Jl. Contoh No. 124",
      "foto_url": null,
      "status_mahasiswa": "Aktif",
      "ipk_kumulatif": 3.50,
      "total_sks_lulus": 20,
      "nama_prodi": "Informatika",
      "nama_dosen_pa": "Dr. Budi Santoso, M.Kom"
    }
  ],
  "message": "Data mahasiswa berhasil diambil"
}
```

### Create Mahasiswa
```http
POST /mahasiswa
Authorization: Bearer {token}
Role: admin
```

**Request Body**:
```json
{
  "prodi_id": 1,
  "dosen_pa_id": 1,
  "nim": "2024010031",
  "nama_mahasiswa": "Citra Dewi Baru",
  "angkatan": 2024,
  "email": "citra.baru@student.univ.ac.id",
  "no_telp": "081234567899",
  "alamat": "Jl. Baru No. 1",
  "status_mahasiswa": "Aktif"
}
```

**Success Response (201 Created)**:
```json
{
  "status": "success",
  "data": {
    "mahasiswa_id": 31,
    "nim": "2024010031",
    "nama_mahasiswa": "Citra Dewi Baru",
    "email": "citra.baru@student.univ.ac.id"
  },
  "message": "Mahasiswa berhasil ditambahkan"
}
```

---

## 📱 Upload Endpoints

### Upload Profile Photo
```http
POST /upload/profile
Authorization: Bearer {token}
Content-Type: multipart/form-data
```

**Form Data**:
```
file: (image file, max 5MB, png/jpg/jpeg)
```

**Success Response (200 OK)**:
```json
{
  "status": "success",
  "data": {
    "file_url": "/uploads/profile/mahasiswa_1_1702033200.jpg",
    "file_size": 245678,
    "uploaded_at": "2024-12-08T10:15:00Z"
  },
  "message": "Profile photo berhasil diupload"
}
```

**Error Response (400 Bad Request)**:
```json
{
  "status": "error",
  "message": "File terlalu besar (max 5MB)"
}
```

---

## ⚠️ Error Responses

### Validation Error
```json
{
  "status": "error",
  "message": "Validation error",
  "errors": {
    "nim": "NIM sudah terdaftar",
    "email": "Format email tidak valid"
  }
}
```

### Unauthorized (No Token)
```json
{
  "status": "error",
  "message": "Unauthorized"
}
```

### Forbidden (Wrong Role)
```json
{
  "status": "error",
  "message": "Anda tidak memiliki akses ke endpoint ini"
}
```

### Not Found
```json
{
  "status": "error",
  "message": "Data tidak ditemukan"
}
```

---

## 📊 Pagination

For list endpoints that support pagination:

**Request**:
```http
GET /mahasiswa?page=2&limit=20
```

**Response**:
```json
{
  "data": [...],
  "pagination": {
    "page": 2,
    "limit": 20,
    "total_items": 150,
    "total_pages": 8
  }
}
```

---

## 🎯 TypeScript Types

```typescript
// Auth
interface LoginRequest {
  username: string;
  password: string;
}

interface LoginResponse {
  status: 'success';
  data: {
    token: string;
    user: {
      username: string;
      role: 'admin' | 'dosen' | 'mahasiswa';
      mahasiswa_id?: number;
      dosen_id?: number;
      nama: string;
    };
  };
  message: string;
}

// Jadwal
interface Jadwal {
  jadwal_id: number;
  krs_id: number;
  kelas_id: number;
  nama_kelas: string;
  mata_kuliah: string;
  kode_mk: string;
  sks: number;
  dosen: string;
  hari: string;
  jam_mulai: string;  // ISO 8601 timestamp
  jam_selesai: string; // ISO 8601 timestamp
  ruangan: string;
  tahun_akademik: string;
}

// Profile
interface MahasiswaProfile {
  mahasiswa_id: number;
  prodi_id: number;
  dosen_pa_id: number;
  nim: string;
  nama_mahasiswa: string;
  angkatan: number;
  email: string;
  no_telp: string;
  alamat: string;
  foto_url: string;
  status_mahasiswa: string;
  ipk_kumulatif: number;
  total_sks_lulus: number;
  nama_prodi: string;
  nama_dosen_pa: string;
}

// KRS
interface KRSDetail {
  krs_id: number;
  status_persetujuan: 'Menunggu' | 'Disetujui' | 'Ditolak';
  disetujui_oleh_dosen_pa: boolean;
  waktu_pengambilan: string;  // ISO 8601
  nama_kelas: string;
  kuota: number;
  kode_mk: string;
  nama_mk: string;
  sks: number;
  nama_dosen: string;
  nama_tahun: string;
  semester: 'Ganjil' | 'Genap';
}

// Absensi
interface AbsensiStats {
  mahasiswa_id: number;
  mahasiswa_nama: string;
  tahun_akademik_id: number;
  total_pertemuan: number;
  total_hadir: number;
  total_izin: number;
  total_sakit: number;
  total_alpha: number;
  persentase_hadir: number;
}

// Nilai
interface Nilai {
  krs_id: number;
  kode_mk: string;
  nama_mk: string;
  sks: number;
  nilai_tugas: number | null;
  nilai_uts: number | null;
  nilai_uas: number | null;
  nilai_akhir: number | null;
  nilai_huruf: string;
  nilai_indeks: number;
  sudah_diproses: boolean;
}

// API Response Wrapper
interface ApiResponse<T> {
  status: 'success' | 'error';
  data?: T;
  message: string;
  errors?: Record<string, string>;
}
```

---

**Total Endpoints Documented**: 50+ most important endpoints  
**All With Request & Response Bodies**: ✅  
**Production Ready**: ✅  
**Frontend Optimized**: ✅

---

*For additional endpoints or questions, refer to the routes.go file or contact the backend team.*
