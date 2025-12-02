# SIAKAD API Documentation - MAHASISWA

**Base URL**: `http://localhost:8080/api/v1`
**Authentication**: Bearer Token (Role: `mahasiswa`)

---

## 1. Academic Information

### Mata Kuliah (Read-Only)

#### Get All Mata Kuliah
**GET** `/my/mata-kuliah`
**Response:** `200 OK`

#### Get Mata Kuliah By ID
**GET** `/my/mata-kuliah/:id`
**Response:** `200 OK`

#### Get Mata Kuliah By Kurikulum
**GET** `/my/mata-kuliah/kurikulum/:kurikulum_id`
**Response:** `200 OK`

### Kelas (Read-Only)

#### Get All Kelas
**GET** `/my/kelas`
**Response:** `200 OK`

#### Get Kelas By ID
**GET** `/my/kelas/:id`
**Response:** `200 OK`

### Jadwal

#### Get My Schedule
**GET** `/my/jadwal`
**Response:** `200 OK` (List of Jadwal for enrolled classes)

---

## 2. Student Activities

### KRS (Kartu Rencana Studi)

#### Create KRS (Enroll Class)
**POST** `/my/krs`
**Body:**
```json
{
  "mahasiswa_id": 1,
  "kelas_id": 1,
  "tahun_akademik_id": 1
}
```
**Response:** `200 OK`

#### Get My KRS
**GET** `/my/krs/saya/:mahasiswa_id`
**Response:** `200 OK`

#### Get KRS Detail
**GET** `/my/krs/detail/:mahasiswa_id/:tahun_akademik_id`
**Response:** `200 OK`

#### Delete KRS (Drop Class)
**DELETE** `/my/krs/:id`
**Response:** `200 OK`

### Tugas

#### Get Tugas By Kelas
**GET** `/my/tugas/kelas/:kelas_id`
**Response:** `200 OK`

#### Get Tugas By ID
**GET** `/my/tugas/:id`
**Response:** `200 OK`

#### Submit Tugas
**POST** `/my/tugas/:id/submit`
**Body:**
```json
{
  "mahasiswa_id": 1,
  "file_tugas": "string (URL/Path)",
  "catatan": "string"
}
```
**Response:** `200 OK`

### Absensi

#### Create Absensi (Check-In)
**POST** `/my/absensi`
*Content-Type: multipart/form-data*
**Form Data:**
- `krs_id`: int (required)
- `pertemuan_ke`: int (required)
- `status_kehadiran`: string (Hadir|Izin|Sakit|Alpha)
- `latitude`: float
- `longitude`: float
- `file`: binary (image)
**Response:** `200 OK`

#### Get Absensi By KRS
**GET** `/my/absensi/krs/:krs_id`
**Response:** `200 OK`

#### Get Absensi Stats
**GET** `/my/absensi/stats`
**Response:** `200 OK`

---

## 3. Profile Management

### Profile

#### Get Profile
**GET** `/my/profile`
**Response:** `200 OK`

#### Update Profile
**PATCH** `/my/profile`
**Body:**
```json
{
  "no_telp": "string",
  "alamat": "string",
  "foto_url": "string"
}
```
**Response:** `200 OK`

### Upload

#### Upload Profile Picture
**POST** `/upload/profile`
*Content-Type: multipart/form-data*
**Form Data:**
- `file`: binary (image)
**Response:** `200 OK`
