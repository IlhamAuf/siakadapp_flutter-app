# Alur Integrasi Absensi Frontend - Update

Dokumen ini merangkum perubahan alur integrasi Absensi setelah perbaikan Backend.

## 1. Halaman Jadwal (Kunci Utama)

Sekarang endpoint jadwal sudah menyertakan `krs_id`. Ini adalah "ticket" untuk masuk ke fitur absensi.

**Endpoint:** `GET /api/v1/my/jadwal`

**Respon Update:**
```json
{
  "data": [
    {
      "jadwal_id": 10,
      "krs_id": 1001,  // <--- FIELD BARU! SIMPAN INI!
      "nama_kelas": "KLS-01",
      "mata_kuliah": "Algoritma",
      ...
    }
  ]
}
```
> **Frontend Action:** Saat user klik salah satu jadwal, kirim nilai `krs_id` ini ke halaman Absensi/Detail Mata Kuliah.

---

## 2. Halaman History Absensi

Gunakan `krs_id` yang didapat dari langkah 1.

**Endpoint:** `GET /api/v1/my/absensi/krs/{krs_id}`

---

## 3. Fitur "Absen Pertemuan Berikutnya"

Gunakan `krs_id` yang didapat dari langkah 1.

**Endpoint:** `GET /api/v1/my/absensi/next?krs_id={krs_id}`

---

## 4. Halaman Dashboard / Statistik Absensi

Endpoint ini sudah diperbaiki. Tidak perlu kirim parameter jika ingin melihat statistik semester aktif.

**Endpoint:** `GET /api/v1/my/absensi/stats`

**Logic Backend:**
-   Jika parameter kosong -> Backend otomatis cari Tahun Akademik yang statusnya "Aktif".
-   Jika ada parameter `tahun_akademik_id` -> Backend ikut kemauan frontend.

**Respon:**
```json
{
  "data": {
     "total_pertemuan": 16,
     "total_hadir": 12,
     "persentase": 75.0,
     ...
  }
}
```
