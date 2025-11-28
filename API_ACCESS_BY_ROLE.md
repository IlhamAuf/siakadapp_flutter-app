# API Access Documentation by Role

Dokumentasi endpoint API SIAKAD berdasarkan role pengguna (Admin, Dosen, Mahasiswa).

---

## 📋 Table of Contents

- [Authentication](#authentication)
- [Admin Access](#admin-access)
- [Dosen Access](#dosen-access)
- [Mahasiswa Access](#mahasiswa-access)
- [Common Routes](#common-routes)

---

## 🔐 Authentication

### Public Routes (No Authentication Required)

| Method | Endpoint | Description | Request Body |
|--------|----------|-------------|--------------|
| `POST` | `/api/v1/auth/login` | Login untuk semua role | `{"nim/nip":"123","password":"xyz"}` |
| `POST` | `/api/v1/auth/register/mahasiswa` | Register mahasiswa baru | [MahasiswaDTO](#mahasiswadto) |
| `POST` | `/api/v1/auth/register/dosen` | Register dosen baru | [DosenDTO](#dosendto) |

#### Login Response
```json
{
  "status": "success",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIs...",
    "user": {
      "id": 1,
      "nim": "123456",
      "nama": "John Doe",
      "role": "mahasiswa"
    }
  }
}
```

### Authenticated Routes (All Roles)

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| `PUT` | `/api/v1/auth/change-password` | Ganti password | ✅ Bearer Token |

---

## 👨‍💼 Admin Access

**Base URL:** `/api/v1`  
**Auth Header:** `Authorization: Bearer <token>`  
**Role Required:** `admin`

### Fakultas Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/fakultas` | Buat fakultas baru |
| `GET` | `/fakultas` | List semua fakultas |
| `GET` | `/fakultas/:id` | Detail fakultas |
| `PUT` | `/fakultas/:id` | Update fakultas |
| `DELETE` | `/fakultas/:id` | Hapus fakultas |

**Request Body (Create/Update):**
```json
{
  "nama": "Fakultas Teknik",
  "kode": "FT"
}
```

---

### Program Studi Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/program-studi` | Buat program studi baru |
| `GET` | `/program-studi` | List semua program studi |
| `GET` | `/program-studi/:id` | Detail program studi |
| `GET` | `/program-studi/fakultas/:fakultas_id` | Program studi by fakultas |
| `PUT` | `/program-studi/:id` | Update program studi |
| `DELETE` | `/program-studi/:id` | Hapus program studi |

**Request Body (Create/Update):**
```json
{
  "nama": "Teknik Informatika",
  "kode": "IF",
  "fakultas_id": 1,
  "jenjang": "S1"
}
```

---

### Kurikulum Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/kurikulum` | Buat kurikulum baru |
| `GET` | `/kurikulum` | List semua kurikulum |
| `GET` | `/kurikulum/:id` | Detail kurikulum |
| `GET` | `/kurikulum/prodi/:prodi_id` | Kurikulum by program studi |
| `PUT` | `/kurikulum/:id` | Update kurikulum |
| `DELETE` | `/kurikulum/:id` | Hapus kurikulum |

**Request Body (Create/Update):**
```json
{
  "nama": "Kurikulum 2024",
  "tahun": "2024",
  "program_studi_id": 1
}
```

---

### Dosen Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/dosen` | Buat dosen baru |
| `GET` | `/dosen` | List semua dosen |
| `GET` | `/dosen/:id` | Detail dosen |
| `GET` | `/dosen/prodi/:prodi_id` | Dosen by program studi |
| `PUT` | `/dosen/:id` | Update dosen |
| `DELETE` | `/dosen/:id` | Hapus dosen |

**Request Body (Create/Update):**
```json
{
  "nip": "1234567890",
  "nama": "Dr. John Doe",
  "email": "john@email.com",
  "no_telp": "08123456789",
  "program_studi_id": 1
}
```

---

### Tahun Akademik Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/tahun-akademik` | Buat tahun akademik baru |
| `GET` | `/tahun-akademik` | List semua tahun akademik |
| `GET` | `/tahun-akademik/:id` | Detail tahun akademik |
| `GET` | `/tahun-akademik/active` | Tahun akademik aktif |
| `PUT` | `/tahun-akademik/:id` | Update tahun akademik |
| `DELETE` | `/tahun-akademik/:id` | Hapus tahun akademik |

**Request Body (Create/Update):**
```json
{
  "nama": "2024/2025 Ganjil",
  "tahun": "2024",
  "semester": "ganjil",
  "tanggal_mulai": "2024-09-01",
  "tanggal_selesai": "2025-01-31",
  "is_active": true
}
```

---

### Mata Kuliah Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/mata-kuliah` | Buat mata kuliah baru |
| `GET` | `/mata-kuliah` | List semua mata kuliah |
| `GET` | `/mata-kuliah/:id` | Detail mata kuliah |
| `GET` | `/mata-kuliah/kurikulum/:kurikulum_id` | Mata kuliah by kurikulum |
| `PUT` | `/mata-kuliah/:id` | Update mata kuliah |
| `DELETE` | `/mata-kuliah/:id` | Hapus mata kuliah |

**Request Body (Create/Update):**
```json
{
  "kode": "IF101",
  "nama": "Algoritma dan Pemrograman",
  "sks": 3,
  "semester": 1,
  "kurikulum_id": 1
}
```

---

### Mahasiswa Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/mahasiswa` | Buat mahasiswa baru |
| `GET` | `/mahasiswa` | List semua mahasiswa |
| `GET` | `/mahasiswa/:id` | Detail mahasiswa |
| `GET` | `/mahasiswa/prodi/:prodi_id` | Mahasiswa by program studi |
| `GET` | `/mahasiswa/angkatan/:angkatan` | Mahasiswa by angkatan |
| `PUT` | `/mahasiswa/:id` | Update mahasiswa |
| `DELETE` | `/mahasiswa/:id` | Hapus mahasiswa |

**Request Body (Create/Update):**
```json
{
  "nim": "123456789",
  "nama": "Jane Doe",
  "email": "jane@email.com",
  "no_telp": "08123456789",
  "angkatan": "2024",
  "program_studi_id": 1
}
```

---

### Kelas Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/kelas` | Buat kelas baru |
| `GET` | `/kelas` | List semua kelas |
| `GET` | `/kelas/:id` | Detail kelas |
| `GET` | `/kelas/matakuliah/:matakuliah_id` | Kelas by mata kuliah |
| `GET` | `/kelas/tahun-akademik/:tahun_akademik_id` | Kelas by tahun akademik |
| `PUT` | `/kelas/:id` | Update kelas |
| `DELETE` | `/kelas/:id` | Hapus kelas |

**Request Body (Create/Update):**
```json
{
  "nama": "IF101-A",
  "mata_kuliah_id": 1,
  "dosen_id": 1,
  "tahun_akademik_id": 1,
  "kuota": 40,
  "jadwal": "Senin, 08:00-10:00"
}
```

---

### KRS Management (Admin)

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/krs` | Buat KRS baru |
| `GET` | `/krs` | List semua KRS |
| `GET` | `/krs/:id` | Detail KRS |
| `GET` | `/krs/mahasiswa/:mahasiswa_id` | KRS by mahasiswa |
| `GET` | `/krs/detail/:mahasiswa_id/:tahun_akademik_id` | KRS detail lengkap |
| `PUT` | `/krs/:id/approve` | Approve KRS |
| `DELETE` | `/krs/:id` | Hapus KRS |

**Request Body (Create):**
```json
{
  "mahasiswa_id": 1,
  "kelas_id": 1,
  "tahun_akademik_id": 1
}
```

**Request Body (Approve):**
```json
{
  "is_approved": true,
  "catatan": "KRS disetujui"
}
```

---

### Tagihan Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/tagihan` | Buat tagihan baru |
| `GET` | `/tagihan` | List semua tagihan |
| `GET` | `/tagihan/:id` | Detail tagihan |
| `GET` | `/tagihan/mahasiswa/:mahasiswa_id` | Tagihan by mahasiswa |
| `PUT` | `/tagihan/:id` | Update tagihan |
| `DELETE` | `/tagihan/:id` | Hapus tagihan |

**Request Body (Create/Update):**
```json
{
  "mahasiswa_id": 1,
  "jenis": "SPP",
  "jumlah": 5000000,
  "semester": 1,
  "tahun_akademik_id": 1,
  "jatuh_tempo": "2024-09-30"
}
```

---

### Pembayaran Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/pembayaran` | Buat pembayaran baru |
| `GET` | `/pembayaran` | List semua pembayaran |
| `GET` | `/pembayaran/:id` | Detail pembayaran |
| `GET` | `/pembayaran/tagihan/:tagihan_id` | Pembayaran by tagihan |
| `GET` | `/pembayaran/mahasiswa/:mahasiswa_id` | Pembayaran by mahasiswa |
| `DELETE` | `/pembayaran/:id` | Hapus pembayaran |

**Request Body (Create):**
```json
{
  "tagihan_id": 1,
  "jumlah": 5000000,
  "metode": "transfer",
  "bukti_url": "http://example.com/bukti.jpg"
}
```

---

### Tugas Management (Admin - Read Only)

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/tugas` | List semua tugas |
| `GET` | `/tugas/:id` | Detail tugas |
| `GET` | `/tugas/kelas/:kelas_id` | Tugas by kelas |

---

## 👨‍🏫 Dosen Access

**Base URL:** `/api/v1/dosen`  
**Auth Header:** `Authorization: Bearer <token>`  
**Role Required:** `dosen`

### Mahasiswa (Read Only)

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/mahasiswa` | List semua mahasiswa |
| `GET` | `/mahasiswa/:id` | Detail mahasiswa |
| `GET` | `/mahasiswa/prodi/:prodi_id` | Mahasiswa by program studi |
| `GET` | `/mahasiswa/angkatan/:angkatan` | Mahasiswa by angkatan |

---

### Mata Kuliah (Read Only)

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/mata-kuliah` | List semua mata kuliah |
| `GET` | `/mata-kuliah/:id` | Detail mata kuliah |
| `GET` | `/mata-kuliah/kurikulum/:kurikulum_id` | Mata kuliah by kurikulum |

---

### Kelas (Read Only)

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/kelas` | List semua kelas |
| `GET` | `/kelas/:id` | Detail kelas |

---

### KRS Management (Approve Only)

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/krs` | List semua KRS |
| `GET` | `/krs/:id` | Detail KRS |
| `GET` | `/krs/mahasiswa/:mahasiswa_id` | KRS by mahasiswa |
| `GET` | `/krs/detail/:mahasiswa_id/:tahun_akademik_id` | KRS detail lengkap |
| `PUT` | `/krs/:id/approve` | Approve/Reject KRS mahasiswa |

**Request Body (Approve):**
```json
{
  "is_approved": true,
  "catatan": "KRS disetujui oleh dosen wali"
}
```

---

### Tugas Management (Full Access)

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/tugas` | Buat tugas baru |
| `GET` | `/tugas/kelas/:kelas_id` | Tugas by kelas |
| `GET` | `/tugas/:id` | Detail tugas |
| `PUT` | `/tugas/:id` | Update tugas |
| `DELETE` | `/tugas/:id` | Hapus tugas |
| `PUT` | `/tugas/submission/:id/grade` | Beri nilai submission |

**Request Body (Create/Update Tugas):**
```json
{
  "kelas_id": 1,
  "judul": "Tugas Algoritma 1",
  "deskripsi": "Membuat program sorting",
  "deadline": "2024-10-15T23:59:59Z",
  "file_url": "http://example.com/tugas.pdf"
}
```

**Request Body (Grade Submission):**
```json
{
  "nilai": 85,
  "feedback": "Bagus, kode rapi dan efisien"
}
```

---

### Absensi Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/absensi/krs/:krs_id` | Absensi by KRS |
| `PUT` | `/absensi/:id` | Update absensi mahasiswa |
| `DELETE` | `/absensi/:id` | Hapus absensi |

**Request Body (Update Absensi):**
```json
{
  "status": "hadir",
  "keterangan": "Tepat waktu"
}
```

---

## 👨‍🎓 Mahasiswa Access

**Base URL:** `/api/v1/mahasiswa`  
**Auth Header:** `Authorization: Bearer <token>`  
**Role Required:** `mahasiswa`

### Mata Kuliah (Read Only)

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/mata-kuliah` | List semua mata kuliah |
| `GET` | `/mata-kuliah/:id` | Detail mata kuliah |
| `GET` | `/mata-kuliah/kurikulum/:kurikulum_id` | Mata kuliah by kurikulum |

---

### Kelas (Read Only)

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/kelas` | List semua kelas |
| `GET` | `/kelas/:id` | Detail kelas |

---

### KRS Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/krs` | Tambah mata kuliah ke KRS |
| `GET` | `/krs/saya/:mahasiswa_id` | KRS saya |
| `GET` | `/krs/detail/:mahasiswa_id/:tahun_akademik_id` | KRS detail lengkap |
| `DELETE` | `/krs/:id` | Hapus mata kuliah dari KRS |

**Request Body (Create KRS):**
```json
{
  "mahasiswa_id": 1,
  "kelas_id": 5,
  "tahun_akademik_id": 1
}
```

> **Note:** Mahasiswa hanya bisa create/delete KRS mereka sendiri. `mahasiswa_id` harus sesuai dengan ID mereka yang login.

---

### Tugas Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/tugas/kelas/:kelas_id` | List tugas by kelas |
| `GET` | `/tugas/:id` | Detail tugas |
| `POST` | `/tugas/:id/submit` | Submit tugas |

**Request Body (Submit Tugas):**
```json
{
  "mahasiswa_id": 1,
  "file_url": "http://example.com/submission.pdf",
  "keterangan": "Tugas selesai tepat waktu"
}
```

---

### Absensi Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| `POST` | `/absensi` | Absen (check-in) |
| `GET` | `/absensi/krs/:krs_id` | Riwayat absensi by KRS |
| `GET` | `/absensi/stats` | Statistik absensi saya |

**Request Body (Create Absensi):**
```json
{
  "krs_id": 1,
  "tanggal": "2024-10-01",
  "status": "hadir",
  "keterangan": "Hadir tepat waktu"
}
```

**Response (Absensi Stats):**
```json
{
  "status": "success",
  "data": {
    "total_pertemuan": 14,
    "hadir": 12,
    "sakit": 1,
    "izin": 1,
    "alpha": 0,
    "persentase_kehadiran": 85.7
  }
}
```

---

## 🔄 Common Routes (All Authenticated Users)

| Method | Endpoint | Description | Role Access |
|--------|----------|-------------|-------------|
| `PUT` | `/api/v1/auth/change-password` | Ganti password | Admin, Dosen, Mahasiswa |
| `GET` | `/health` | Health check | Public |
| `GET` | `/swagger/*` | API Documentation | Public |

---

## 📝 Response Format

### Success Response
```json
{
  "status": "success",
  "data": {
    "id": 1,
    "nama": "John Doe",
    ...
  }
}
```

### Error Response
```json
{
  "status": "error",
  "message": "Validation error",
  "errors": [
    "NIM sudah terdaftar",
    "Email tidak valid"
  ]
}
```

### Pagination Response
```json
{
  "status": "success",
  "data": [...],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 150,
    "total_pages": 8
  }
}
```

---

## 🔐 Authentication Example

### 1. Login
```bash
curl -X POST http://localhost:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "nim": "123456789",
    "password": "password123"
  }'
```

### 2. Use Token
```bash
curl -X GET http://localhost:8080/api/v1/mahasiswa/krs/saya/1 \
  -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIs..."
```

---

## 🛡️ Permission Matrix

| Endpoint Type | Admin | Dosen | Mahasiswa |
|--------------|-------|-------|-----------|
| Auth (Change Password) | ✅ | ✅ | ✅ |
| Fakultas | ✅ CRUD | ❌ | ❌ |
| Program Studi | ✅ CRUD | ❌ | ❌ |
| Kurikulum | ✅ CRUD | ❌ | ❌ |
| Dosen | ✅ CRUD | ❌ | ❌ |
| Tahun Akademik | ✅ CRUD | ❌ | ❌ |
| Mata Kuliah | ✅ CRUD | ✅ Read | ✅ Read |
| Mahasiswa | ✅ CRUD | ✅ Read | ❌ |
| Kelas | ✅ CRUD | ✅ Read | ✅ Read |
| KRS | ✅ CRUD + Approve | ✅ Read + Approve | ✅ Self CRUD |
| Tagihan | ✅ CRUD | ❌ | ❌ |
| Pembayaran | ✅ CRUD | ❌ | ❌ |
| Tugas | ✅ Read | ✅ CRUD + Grade | ✅ Read + Submit |
| Absensi | ✅ Read | ✅ Update/Delete | ✅ Create + Read |

**Legend:**
- ✅ = Full Access
- ✅ Read = Read Only
- ✅ CRUD = Create, Read, Update, Delete
- ✅ Self CRUD = Only for own data
- ❌ = No Access

---

## 📚 Additional Resources

- [Swagger UI](http://localhost:8080/swagger/index.html) - Interactive API documentation
- [Postman Collection](#) - Import untuk testing
- [DEPLOYMENT.md](./DEPLOYMENT.md) - Deployment guide

---

**Base URL Production:** `https://siakad.yusufsoftware.my.id`  
**Base URL Development:** `http://localhost:8080`

**Version:** 1.0  
**Last Updated:** 2024-11-27
