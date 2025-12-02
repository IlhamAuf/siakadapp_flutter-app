# SIAKAD API Documentation - DOSEN

**Base URL**: `http://localhost:8080/api/v1`
**Authentication**: Bearer Token (Role: `dosen`)

---

## 1. Academic Management

### Mahasiswa (Read-Only)

#### Get All Mahasiswa
**GET** `/dosen/mahasiswa`
**Response:** `200 OK`

#### Get Mahasiswa By ID
**GET** `/dosen/mahasiswa/:id`
**Response:** `200 OK`

#### Get Mahasiswa By Prodi
**GET** `/dosen/mahasiswa/prodi/:prodi_id`
**Response:** `200 OK`

#### Get Mahasiswa By Angkatan
**GET** `/dosen/mahasiswa/angkatan/:angkatan`
**Response:** `200 OK`

### Mata Kuliah (Read-Only)

#### Get All Mata Kuliah
**GET** `/dosen/mata-kuliah`
**Response:** `200 OK`

#### Get Mata Kuliah By ID
**GET** `/dosen/mata-kuliah/:id`
**Response:** `200 OK`

#### Get Mata Kuliah By Kurikulum
**GET** `/dosen/mata-kuliah/kurikulum/:kurikulum_id`
**Response:** `200 OK`

### Kelas (Read-Only)

#### Get All Kelas
**GET** `/dosen/kelas`
**Response:** `200 OK`

#### Get Kelas By ID
**GET** `/dosen/kelas/:id`
**Response:** `200 OK`

### KRS (Approval)

#### Get All KRS
**GET** `/dosen/krs`
**Response:** `200 OK`

#### Get KRS By ID
**GET** `/dosen/krs/:id`
**Response:** `200 OK`

#### Get KRS By Mahasiswa
**GET** `/dosen/krs/mahasiswa/:mahasiswa_id`
**Response:** `200 OK`

#### Get KRS Detail
**GET** `/dosen/krs/detail/:mahasiswa_id/:tahun_akademik_id`
**Response:** `200 OK`

#### Approve KRS
**PUT** `/dosen/krs/:id/approve`
**Body:**
```json
{
  "krs_id": 1,
  "disetujui": true,
  "catatan": "string"
}
```
**Response:** `200 OK`

---

## 2. Teaching Management

### Tugas

#### Create Tugas
**POST** `/dosen/tugas`
**Body:**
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
**Response:** `200 OK`

#### Get Tugas By Kelas
**GET** `/dosen/tugas/kelas/:kelas_id`
**Response:** `200 OK`

#### Get Tugas By ID
**GET** `/dosen/tugas/:id`
**Response:** `200 OK`

#### Update Tugas
**PUT** `/dosen/tugas/:id`
**Body:**
```json
{
  "judul": "string",
  "deskripsi": "string",
  "jenis": "string",
  "deadline": "string",
  "file_soal": "string"
}
```
**Response:** `200 OK`

#### Delete Tugas
**DELETE** `/dosen/tugas/:id`
**Response:** `200 OK`

#### Grade Submission
**PUT** `/dosen/tugas/submission/:id/grade`
**Body:**
```json
{
  "nilai": 85.5,
  "komentar_dosen": "string"
}
```
**Response:** `200 OK`

### Absensi

#### Get Absensi By KRS
**GET** `/dosen/absensi/krs/:krs_id`
**Response:** `200 OK`

#### Update Absensi
**PUT** `/dosen/absensi/:id`
**Body:**
```json
{
  "status_kehadiran": "string (Hadir|Izin|Sakit|Alpha)",
  "catatan": "string"
}
```
**Response:** `200 OK`

#### Delete Absensi
**DELETE** `/dosen/absensi/:id`
**Response:** `200 OK`

### Jadwal

#### Create Jadwal
**POST** `/dosen/jadwal`
**Body:**
```json
{
  "kelas_id": 1,
  "hari": "string (required)",
  "jam_mulai": "08:00",
  "jam_selesai": "10:00",
  "ruangan": "string (required)"
}
```
**Response:** `200 OK`

#### Get Jadwal By Kelas
**GET** `/dosen/jadwal/kelas/:kelas_id`
**Response:** `200 OK`
