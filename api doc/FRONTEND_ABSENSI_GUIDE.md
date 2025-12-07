# 📘 Panduan Lengkap Implementasi Fitur Absensi (Frontend Guide)

Dokumen ini dirancang khusus agar mudah dipahami oleh siapapun (termasuk Anak Magang / Junior Dev). Ikuti langkah-langkah di bawah ini secara berurutan untuk mengimplementasikan fitur Absensi dengan benar.

---

## 🧭 Alur Besar (Big Picture)

Fitur absensi **TIDAK BERDIRI SENDIRI**. Alurnya dimulai dari **Jadwal Kuliah**:

1.  **Menu Jadwal**: User melihat daftar mata kuliah hari ini.
2.  **Klik Matkul**: User memilih salah satu jadwal.
3.  **Detail Absensi**: User melihat riwayat kehadiran (Log).
4.  **Cek Giliran**: User mengecek "Sekarang pertemuan ke berapa?".
5.  **Eksekusi Absen**: User melakukan selfie & kirim lokasi.

---

## 🛠️ Tahap 1: Halaman Jadwal (Entry Point)

Halaman ini adalah *gerbang utama*. Jangan sampai salah ambil ID di sini.

**Endpoint:** `GET /api/v1/my/jadwal`
**Method:** `GET`
**Auth:** Bearer Token (Mahasiswa)

**Response Preview:**
```json
{
  "status": "success",
  "data": [
    {
      "jadwal_id": 10,
      "krs_id": 1001,       // <--- 🚨 PENTING: SIMPAN INI! Ini kuncinya.
      "nama_kelas": "KLS-01",
      "mata_kuliah": "Algoritma Pemrograman",
      "hari": "Senin",
      "jam_mulai": "08:00",
      ...
    }
  ]
}
```

**⚠️ Aturan Main:**
*   Saat user menekan salah satu card jadwal, **JANGAN** hanya melempar `jadwal_id` atau `kelas_id`.
*   **WAJIB** melempar `krs_id` (contoh: `1001`) ke halaman berikutnya (Halaman Detail Absensi).
*   Tanpa `krs_id`, kamu tidak bisa mengambil history absensi mahasiswa tersebut.

---

## 🛠️ Tahap 2: Halaman Detail & History Absensi

Disini user melihat daftar kehadiran mereka sebelumnya.

**Endpoint:** `GET /api/v1/my/absensi/krs/{krs_id}`
**Contoh URL:** `/api/v1/my/absensi/krs/1001`

**Logic Frontend:**
1.  Ambil parameter `krs_id` yang dikirim dari halaman Jadwal.
2.  Panggil endpoint di atas.
3.  Tampilkan datanya dalam List/Table:
    *   **Pertemuan Ke**: 1, 2, 3...
    *   **Tanggal**: 2024-12-08
    *   **Status**: Hadir/Sakit/Izin
    *   **Lokasi**: (Opsional, bisa lihat di map)
    *   **Foto**: (Opsional, tampilkan thumbnail)

---

## 🛠️ Tahap 3: Cek "Next Meeting" (Pertemuan Berikutnya)

Ini fitur pintar. Daripada user bingung isi manual "Sekarang pertemuan 5 atau 6 ya?", biarkan Backend yang hitung.

**Endpoint:** `GET /api/v1/my/absensi/next?krs_id={krs_id}`
**Contoh URL:** `/api/v1/my/absensi/next?krs_id=1001`

**Response Preview:**
```json
{
  "data": {
    "krs_id": 1001,
    "last_pertemuan": 3,      // Terakhir kali absen pertemuan 3
    "next_pertemuan": 4,      // 🚨 PENTING: User harus absen untuk pertemuan 4
    "is_eligible": true,      // true = Boleh absen, false = Jatah habis (16x)
    "max_pertemuan": 16,
    "info": "Pertemuan berikutnya adalah pertemuan ke-4"
  }
}
```

**Logic Frontend:**
1.  Panggil endpoint ini segera setelah halaman Detail terbuka.
2.  Simpan nilai `next_pertemuan` (contoh: `4`) ke dalam variabel state.
3.  Cek `is_eligible`:
    *   ✅ **Jika true**: Tampilkan Tombol Besar **"Lakukan Absensi Pertemuan 4"**.
    *   ❌ **Jika false**: Tampilkan pesan "Mata kuliah ini sudah selesai (16/16)". Jangan tampilkan tombol absen.

---

## 🛠️ Tahap 4: Eksekusi Absensi (Kamera & Lokasi)

Saat tombol "Lakukan Absensi" ditekan:

1.  **Buka Kamera**: Minta user selfie.
2.  **Ambil Lokasi**: Ambil Lat/Long GPS saat ini.
3.  **Siapkan Data**:
    *   `krs_id`: (Dari Tahap 1) -> `1001`
    *   `pertemuan_ke`: (Dari Tahap 3) -> `4`
    *   `foto`: (File image `jpg/png`)
    *   `latitude`: `-6.123`
    *   `longitude`: `106.321`

**Endpoint:** `POST /api/v1/my/absensi`
**Content-Type:** `multipart/form-data`

**Response:**
*   **200 OK**: Sukses! Refresh halaman History (Tahap 2) agar data baru muncul.
*   **400 Bad Request**: "Jarak terlalu jauh!" -> Tampilkan pesan error ke user "Anda di luar radius kampus".

---

## 📊 Bonus: Dashboard Statistik

Untuk menampilkan *"Total Kehadiran: 12, Alpha: 0"*.

**Endpoint:** `GET /api/v1/my/absensi/stats`
**Catatan:** Tidak perlu kirim parameter apapun! Backend otomatis tahu Tahun Akademik yang sedang aktif.

**Response Preview:**
```json
{
  "data": {
    "total_hadir": 10,
    "total_izin": 1,
    "total_sakit": 1,
    "total_alpha": 0,
    "persentase_kehadiran": 85.5
  }
}
```

---

## 💡 Cheat Sheet untuk Developer

| Halaman | Action | Endpoint | Parameter Penting |
| :--- | :--- | :--- | :--- |
| **Jadwal** | Load List | `GET /my/jadwal` | - |
| **Jadwal** | **Klik Item** | - | **Simpan `krs_id`!** |
| **Detail** | Load History | `GET /my/absensi/krs/:id` | `krs_id` |
| **Detail** | **Cek Next** | `GET /my/absensi/next` | `?krs_id=...` |
| **Form** | **Submit** | `POST /my/absensi` | `krs_id`, `pertemuan_ke`, `foto`, `lat/long` |

**Selamat Ngoding! 🚀**
