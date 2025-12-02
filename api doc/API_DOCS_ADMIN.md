# SIAKAD API Documentation - ADMIN

**Base URL**: `http://localhost:8080/api/v1`
**Authentication**: Bearer Token (Role: `admin`)

---

## 1. Master Data Management

### Fakultas

#### Create Fakultas
**POST** `/fakultas`
**Body:**
```json
{
  "kode_fakultas": "string (required, max:10, unique)",
  "nama_fakultas": "string (required, max:100)"
}
```
**Response:** `200 OK`

#### Get All Fakultas
**GET** `/fakultas`
**Response:** `200 OK` (List of Fakultas)

#### Get Fakultas By ID
**GET** `/fakultas/:id`
**Response:** `200 OK`

#### Update Fakultas
**PUT** `/fakultas/:id`
**Body:** Same as Create
**Response:** `200 OK`

#### Delete Fakultas
**DELETE** `/fakultas/:id`
**Response:** `200 OK`

### Program Studi

#### Create Prodi
**POST** `/program-studi`
**Body:**
```json
{
  "fakultas_id": 1,
  "kode_prodi": "string (required, max:10, unique)",
  "nama_prodi": "string (required, max:100)",
  "jenjang": "string (required, max:5)"
}
```
**Response:** `200 OK`

#### Get All Prodi
**GET** `/program-studi`
**Response:** `200 OK` (List of Prodi)

#### Get Prodi By ID
**GET** `/program-studi/:id`
**Response:** `200 OK`

#### Get Prodi By Fakultas
**GET** `/program-studi/fakultas/:fakultas_id`
**Response:** `200 OK`

#### Update Prodi
**PUT** `/program-studi/:id`
**Body:** Same as Create
**Response:** `200 OK`

#### Delete Prodi
**DELETE** `/program-studi/:id`
**Response:** `200 OK`

### Kurikulum

#### Create Kurikulum
**POST** `/kurikulum`
**Body:**
```json
{
  "prodi_id": 1,
  "kode_kurikulum": "string (required, max:20, unique)",
  "nama_kurikulum": "string (required, max:100)",
  "tahun_mulai": 2023,
  "status_kurikulum": true
}
```
**Response:** `200 OK`

#### Get All Kurikulum
**GET** `/kurikulum`
**Response:** `200 OK`

#### Get Kurikulum By ID
**GET** `/kurikulum/:id`
**Response:** `200 OK`

#### Get Kurikulum By Prodi
**GET** `/kurikulum/:prodi_id`
**Response:** `200 OK`

#### Update Kurikulum
**PUT** `/kurikulum/:id`
**Body:** Same as Create
**Response:** `200 OK`

#### Delete Kurikulum
**DELETE** `/kurikulum/:id`
**Response:** `200 OK`

### Tahun Akademik

#### Create Tahun Akademik
**POST** `/tahun-akademik`
**Body:**
```json
{
  "kode_tahun": "string (required, max:10, unique)",
  "nama_tahun": "string (required, max:50)",
  "semester": "string (required, max:10)",
  "status_krs": "string (required, max:20)",
  "status_penilaian": "string (required, max:20)"
}
```
**Response:** `200 OK`

#### Get All Tahun Akademik
**GET** `/tahun-akademik`
**Response:** `200 OK`

#### Get Active Tahun Akademik
**GET** `/tahun-akademik/active`
**Response:** `200 OK`

#### Update Tahun Akademik
**PUT** `/tahun-akademik/:id`
**Body:** Same as Create
**Response:** `200 OK`

#### Delete Tahun Akademik
**DELETE** `/tahun-akademik/:id`
**Response:** `200 OK`

### Mata Kuliah

#### Create Mata Kuliah
**POST** `/mata-kuliah`
**Body:**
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
**Response:** `200 OK`

#### Get All Mata Kuliah
**GET** `/mata-kuliah`
**Response:** `200 OK`

#### Get Mata Kuliah By ID
**GET** `/mata-kuliah/:id`
**Response:** `200 OK`

#### Get Mata Kuliah By Kurikulum
**GET** `/mata-kuliah/kurikulum/:kurikulum_id`
**Response:** `200 OK`

#### Update Mata Kuliah
**PUT** `/mata-kuliah/:id`
**Body:** Same as Create
**Response:** `200 OK`

#### Delete Mata Kuliah
**DELETE** `/mata-kuliah/:id`
**Response:** `200 OK`

### Dosen

#### Create Dosen
**POST** `/dosen`
**Body:**
```json
{
  "prodi_id": 1,
  "nidn": "string (required, max:20, unique)",
  "nama_dosen": "string (required, max:150)",
  "email": "string (required, email, unique)",
  "no_telp": "string (max:20)"
}
```
**Response:** `200 OK`

#### Get All Dosen
**GET** `/dosen`
**Response:** `200 OK`

#### Get Dosen By ID
**GET** `/dosen/:id`
**Response:** `200 OK`

#### Get Dosen By Prodi
**GET** `/dosen/prodi/:prodi_id`
**Response:** `200 OK`

#### Update Dosen
**PUT** `/dosen/:id`
**Body:** Same as Create
**Response:** `200 OK`

#### Delete Dosen
**DELETE** `/dosen/:id`
**Response:** `200 OK`

### Mahasiswa

#### Create Mahasiswa
**POST** `/mahasiswa`
**Body:**
```json
{
  "prodi_id": 1,
  "dosen_pa_id": 1,
  "nim": "string (required, max:20, unique)",
  "nama_mahasiswa": "string (required, max:150)",
  "angkatan": 2023,
  "email": "string (required, email, unique)",
  "no_telp": "string",
  "alamat": "string",
  "status_mahasiswa": "string (max:20)"
}
```
**Response:** `200 OK`

#### Get All Mahasiswa
**GET** `/mahasiswa`
**Response:** `200 OK`

#### Get Mahasiswa By ID
**GET** `/mahasiswa/:id`
**Response:** `200 OK`

#### Get Mahasiswa By Prodi
**GET** `/mahasiswa/prodi/:prodi_id`
**Response:** `200 OK`

#### Get Mahasiswa By Angkatan
**GET** `/mahasiswa/angkatan/:angkatan`
**Response:** `200 OK`

#### Update Mahasiswa
**PUT** `/mahasiswa/:id`
**Body:** Same as Create
**Response:** `200 OK`

#### Delete Mahasiswa
**DELETE** `/mahasiswa/:id`
**Response:** `200 OK`

### Kelas

#### Create Kelas
**POST** `/kelas`
**Body:**
```json
{
  "matakuliah_id": 1,
  "tahun_akademik_id": 1,
  "dosen_id": 1,
  "nama_kelas": "string (required, max:20)",
  "kuota": 40
}
```
**Response:** `200 OK`

#### Get All Kelas
**GET** `/kelas`
**Response:** `200 OK`

#### Get Kelas By ID
**GET** `/kelas/:id`
**Response:** `200 OK`

#### Get Kelas By Mata Kuliah
**GET** `/kelas/matakuliah/:matakuliah_id`
**Response:** `200 OK`

#### Get Kelas By Tahun Akademik
**GET** `/kelas/tahun-akademik/:tahun_akademik_id`
**Response:** `200 OK`

#### Update Kelas
**PUT** `/kelas/:id`
**Body:** Same as Create
**Response:** `200 OK`

#### Delete Kelas
**DELETE** `/kelas/:id`
**Response:** `200 OK`

---

## 2. Academic Management (Admin)

### KRS

#### Create KRS (Admin Override)
**POST** `/krs`
**Body:**
```json
{
  "mahasiswa_id": 1,
  "kelas_id": 1,
  "tahun_akademik_id": 1
}
```
**Response:** `200 OK`

#### Get All KRS
**GET** `/krs`
**Response:** `200 OK`

#### Get KRS By ID
**GET** `/krs/:id`
**Response:** `200 OK`

#### Get KRS By Mahasiswa
**GET** `/krs/mahasiswa/:mahasiswa_id`
**Response:** `200 OK`

#### Get KRS Detail
**GET** `/krs/detail/:mahasiswa_id/:tahun_akademik_id`
**Response:** `200 OK`

#### Approve KRS
**PUT** `/krs/:id/approve`
**Body:**
```json
{
  "krs_id": 1,
  "disetujui": true,
  "catatan": "string"
}
```
**Response:** `200 OK`

#### Delete KRS
**DELETE** `/krs/:id`
**Response:** `200 OK`

### Jadwal

#### Create Jadwal
**POST** `/jadwal`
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
**GET** `/jadwal/kelas/:kelas_id`
**Response:** `200 OK`

### Tugas

#### Get All Tugas
**GET** `/tugas`
**Response:** `200 OK`

#### Get Tugas By ID
**GET** `/tugas/:id`
**Response:** `200 OK`

#### Get Tugas By Kelas
**GET** `/tugas/kelas/:kelas_id`
**Response:** `200 OK`

---

## 3. Finance Management (Admin)

### Tagihan

#### Create Tagihan
**POST** `/tagihan`
**Body:**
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
**Response:** `200 OK`

#### Get All Tagihan
**GET** `/tagihan`
**Response:** `200 OK`

#### Get Tagihan By ID
**GET** `/tagihan/:id`
**Response:** `200 OK`

#### Get Tagihan By Mahasiswa
**GET** `/tagihan/mahasiswa/:mahasiswa_id`
**Response:** `200 OK`

#### Update Tagihan
**PUT** `/tagihan/:id`
**Body:** Same as Create
**Response:** `200 OK`

#### Delete Tagihan
**DELETE** `/tagihan/:id`
**Response:** `200 OK`

### Pembayaran

#### Create Pembayaran
**POST** `/pembayaran`
**Body:**
```json
{
  "tagihan_id": 1,
  "mahasiswa_id": 1,
  "jumlah_bayar": 5000000,
  "metode_bayar": "string",
  "bukti_bayar": "string"
}
```
**Response:** `200 OK`

#### Get All Pembayaran
**GET** `/pembayaran`
**Response:** `200 OK`

#### Get Pembayaran By ID
**GET** `/pembayaran/:id`
**Response:** `200 OK`

#### Get Pembayaran By Tagihan
**GET** `/pembayaran/tagihan/:tagihan_id`
**Response:** `200 OK`

#### Get Pembayaran By Mahasiswa
**GET** `/pembayaran/mahasiswa/:mahasiswa_id`
**Response:** `200 OK`

#### Delete Pembayaran
**DELETE** `/pembayaran/:id`
**Response:** `200 OK`

---

## 4. Information Management (Admin)

### Berita

#### Create Berita
**POST** `/berita`
**Body:**
```json
{
  "judul": "string (required)",
  "konten": "string (required)",
  "kategori": "string (required)",
  "gambar_url": "string",
  "is_published": true
}
```
**Response:** `200 OK`

#### Update Berita
**PUT** `/berita/:id`
**Body:** Same as Create
**Response:** `200 OK`

#### Delete Berita
**DELETE** `/berita/:id`
**Response:** `200 OK`
