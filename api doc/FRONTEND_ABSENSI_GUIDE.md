# Panduan Implementasi Fitur Absensi (Frontend)

Dokumen ini menjelaskan cara mengimplementasikan fitur Absensi di Frontend, termasuk menampilkan History Absensi dan Menyiapkan Absensi untuk Pertemuan Berikutnya.

## 1. Menampilkan History Absensi

Untuk menampilkan riwayat absensi mahasiswa pada suatu mata kuliah.

**Endpoint:** `GET /api/v1/my/absensi/krs/:krs_id` (atau `/dosen/absensi/krs/:krs_id` untuk dosen)

**Method:** `GET`
**Auth:** Bearer Token (Mahasiswa)

**Contoh Response:**
```json
{
  "status": "success",
  "data": [
    {
      "absensi_id": 10,
      "krs_id": 123,
      "pertemuan_ke": 1,
      "tanggal": "2024-01-20",
      "status_kehadiran": "Hadir",
      "waktu_absen": "2024-01-20T08:05:00Z",
      "latitude": -6.123456,
      "longitude": 106.123456,
      "foto_url": "http://api.com/uploads/...",
      "catatan": ""
    },
    {
      "absensi_id": 15,
      "krs_id": 123,
      "pertemuan_ke": 2,
      ...
    }
  ]
}
```

**Langkah Implementasi Frontend:**
1.  Panggil API ini saat user membuka detail mata kuliah.
2.  Tampilkan dalam bentuk List atau Table.
3.  Urutkan berdasarkan `pertemuan_ke` (Ascending/Descending).

---

## 2. Fitur "Absen Pertemuan Berikutnya"

Untuk mengetahui pertemuan ke berapa yang harus dilakukan mahasiswa selanjutnya tanpa perlu menebak-nebak.

**Endpoint:** `GET /api/v1/my/absensi/next?krs_id=:krs_id`

**Method:** `GET`
**Auth:** Bearer Token (Mahasiswa)

**Contoh Response:**
```json
{
  "status": "success",
  "data": {
    "krs_id": 123,
    "last_pertemuan": 3,
    "next_pertemuan": 4,
    "is_eligible": true,
    "max_pertemuan": 16,
    "info": "Pertemuan berikutnya adalah pertemuan ke-4"
  }
}
```

**Logika Frontend:**
1.  Panggil endpoint ini.
2.  Cek `is_eligible`.
    *   Jika `true`: Tampilkan tombol **"Lakukan Absensi Pertemuan Ke-{next_pertemuan}"**.
    *   Jika `false`: Tampilkan pesan "Semua pertemuan telah selesai (16/16)".
3.  Simpan nilai `next_pertemuan` ke dalam state/variabel.

---

## 3. Melakukan Submit Absensi

Saat tombol absen ditekan, kirim data ke backend.

**Endpoint:** `POST /api/v1/my/absensi`

**Method:** `POST (Multipart/Form-Data)`
**Auth:** Bearer Token (Mahasiswa)

**Body (Form Data):**
*   `krs_id`: (Integer) ID KRS
*   `pertemuan_ke`: (Integer) Ambil dari nilai `next_pertemuan` di atas.
*   `status_kehadiran`: "Hadir" (Default)
*   `latitude`: (Float) Ambil dari GPS HP.
*   `longitude`: (Float) Ambil dari GPS HP.
*   `akurasi_lokasi`: (Float) Akurasi GPS (opsional).
*   `foto`: (File) File foto selfie/bukti kehadiran.
*   `catatan`: (String) Opsional.

**Validasi Lokasi:**
Backend akan otomatis mengecek apakah koordinat yang dikirim berada dalam radius kampus (sekarang mendukung multi-kampus).

---

## Ringkasan Flow UX

1.  **Halaman Detail Mata Kuliah**:
    *   `Load History` -> Tampilkan list kehadiran.
    *   `Check Next Meeting` -> Panggil `/next`.
2.  **Tombol Action**:
    *   Jika *Next Meeting Eligible*: Munculkan tombol "Absen Sekarang (Pertemuan X)".
    *   Jika *Not Eligible*: Disable tombol.
3.  **Klik Absen**:
    *   Buka Kamera & GPS.
    *   Ambil Foto.
    *   POST ke `/absensi` dengan data `pertemuan_ke` dari langkah 1.
4.  **Sukses**:
    *   Refresh list history.
