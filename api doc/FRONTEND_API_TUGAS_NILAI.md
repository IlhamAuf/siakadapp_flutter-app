# API Documentation: Manajemen Tugas & Penilaian

## Overview

Dokumen ini menjelaskan API untuk fitur Tugas dan Penilaian, termasuk alur baru untuk penilaian otomatis (_auto-grading_). 

Fitur utama:
- **Dosen** dapat melihat daftar mahasiswa yang sudah mengumpulkan tugas.
- **Dosen** memberikan nilai pada submission.
- **Sistem** otomatis menghitung rata-rata nilai tugas atau memperbarui nilai UTS/UAS di transkrip mahasiswa secara _real-time_.

---

## 1. Dosen Endpoints

### 1.1 Lihat Daftar Pengumpulan Tugas (NEW)

Mengambil daftar mahasiswa yang sudah (atau belum) mengumpulkan tugas tertentu.

```http
GET /api/v1/dosen/tugas/:tugas_id/submissions
```

**Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `tugas_id`| int  | ✅       | ID Tugas |

**Response (Success 200):**
```json
{
  "message": "Data pengumpulan tugas berhasil diambil",
  "data": [
    {
      "pengumpulan_id": 10,
      "tugas_id": 5,
      "mahasiswa_id": 101,
      "nama_mahasiswa": "Budi Santoso",
      "file_tugas": "assignments/tugas_5_101.pdf",
      "catatan": "Maaf terlambat pak",
      "nilai": 0,
      "komentar_dosen": "",
      "tanggal_pengumpulan": "2026-01-30 10:00:00",
      "status": "Diserahkan" // "Diserahkan", "Dinilai", "Terlambat"
    },
    {
      "pengumpulan_id": 11,
      "tugas_id": 5,
      "mahasiswa_id": 102,
      "nama_mahasiswa": "Siti Aminah",
      "file_tugas": "assignments/tugas_5_102.pdf",
      "catatan": "",
      "nilai": 85.5,
      "komentar_dosen": "Bagus, tapi referensi kurang",
      "tanggal_pengumpulan": "2026-01-30 09:30:00",
      "status": "Dinilai"
    }
  ]
}
```

---

### 1.2 Beri Nilai Tugas (Grading)

Memberikan nilai pada submission mahasiswa. **PENTING:** Endpoint ini memicu perhitungan ulang nilai akhir mahasiswa secara otomatis.

```http
PUT /api/v1/dosen/tugas/submission/:pengumpulan_id/grade
```

**Request Body:**
```json
{
  "nilai": 90,           // Float (0-100)
  "komentar_dosen": "Kerja bagus!" // Optional
}
```

**Logic Penilaian Otomatis:**
1.  **Jika Jenis Tugas = "UTS"**: Nilai langsung masuk ke komponen `Nilai UTS` di transkrip.
2.  **Jika Jenis Tugas = "UAS"**: Nilai langsung masuk ke komponen `Nilai UAS` di transkrip.
3.  **Lainnya (Tugas, Kuis, Proyek)**: 
    - Sistem mengambil semua tugas lain (non-UTS/UAS) milik mahasiswa tersebut di kelas yang sama.
    - Menghitung **rata-rata** nilai.
    - Hasil rata-rata masuk ke komponen `Nilai Tugas` di transkrip.
4.  **Nilai Akhir (A, B, C)** langsung diupdate di tabel `Nilai`.

**Response (Success 200):**
```json
{
  "message": "Nilai berhasil disimpan",
  "data": {
    "pengumpulan_id": 10,
    "nilai": 90,
    "status": "Dinilai",
    "komentar_dosen": "Kerja bagus!",
    ...
  }
}
```

---

## 2. Mahasiswa Endpoints

### 2.1 Lihat Detail Tugas

```http
GET /api/v1/my/tugas/:id
```

**Response:**
```json
{
  "message": "Data tugas berhasil diambil",
  "data": {
    "tugas_id": 5,
    "kelas_id": 2,
    "judul": "Tugas 1 - Algoritma",
    "deskripsi": "Kerjakan soal halaman 10",
    "jenis": "Tugas", // "Tugas", "UTS", "UAS", "Kuis", "Proyek"
    "deadline": "2026-02-01 23:59:59",
    "file_soal": "soal/tugas1.pdf",
    "dibuat_oleh": 1,
    "created_at": "2026-01-28 08:00:00"
  }
}
```

---

### 2.2 Submit Tugas

```http
POST /api/v1/my/tugas/:id/submit
```

**Request Body:**
```json
{
  "mahasiswa_id": 101, // ID Mahasiswa yang login
  "file_tugas": "path/to/uploaded/file.pdf", // Upload dulu via /api/v1/upload/file
  "catatan": "Ini tugas saya pak"
}
```

**Response (Success 201):**
```json
{
  "message": "Tugas berhasil dikumpulkan",
  "data": {
    "pengumpulan_id": 12,
    "status": "Diserahkan",
    "tanggal_pengumpulan": "..."
  }
}
```

---

## 3. Catatan Implementasi Frontend

1.  **Halaman Detail Tugas (Dosen)**:
    - Tampilkan detail tugas (Judul, Deadline, dll).
    - Panggil endpoint **1.1** untuk menampilkan tabel submission.
    - Di tabel, sediakan tombol "Nilai" yang membuka modal/input untuk memanggil endpoint **1.2**.
    - Tampilkan kolom `status` ("Diserahkan", "Dinilai", "Terlambat").

2.  **Validasi Input Nilai**:
    - Pastikan nilai yang dikirim antara 0 - 100.
    
3.  **Feedback**:
    - Setelah nilai disimpan, beri notifikasi "Nilai berhasil disimpan dan transkrip diperbarui".

