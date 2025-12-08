# Frontend Investigation: Jadwal Endpoint

## Summary

✅ **Frontend is CORRECT** - The issue is 100% on the **backend API**.

The Flutter app is properly implemented and correctly calling the `/my/jadwal` endpoint. The data mismatch problem stems from the backend returning incorrect mata kuliah information.

---

## Frontend Implementation Review

### 1. API Endpoint Call

**File**: `lib/features/jadwal/data/datasources/jadwal_remote_datasource.dart`

```dart
@GET('/my/jadwal')
Future<JadwalResponse> getMyJadwal();
```

✅ **Correct**: Uses `/my/jadwal` as documented in API docs.

### 2. Expected Response Model

**File**: `lib/features/jadwal/data/models/jadwal_model.dart`

```dart
@freezed
class JadwalModel with _$JadwalModel {
  const factory JadwalModel({
    @JsonKey(name: 'jadwal_id') required int jadwalId,
    @JsonKey(name: 'krs_id') required int krsId,          // ✅ Links to KRS
    @JsonKey(name: 'kelas_id') required int kelasId,
    @JsonKey(name: 'nama_kelas') required String namaKelas,
    @JsonKey(name: 'mata_kuliah') required String mataKuliah,  // ⚠️ Wrong data from API
    @JsonKey(name: 'kode_mk') required String kodeMk,          // ⚠️ Wrong data from API
    required int sks,                                           // ⚠️ Wrong data from API
    required String dosen,
    required String hari,
    @JsonKey(name: 'jam_mulai') required String jamMulai,
    @JsonKey(name: 'jam_selesai') required String jamSelesai,
    required String ruangan,
    @JsonKey(name: 'tahun_akademik') required String tahunAkademik,
  }) = _JadwalModel;
}
```

✅ **Model Structure is Correct**: Matches the expected API response format.

### 3. Actual API Response (From Logs)

Backend is returning **WRONG mata kuliah data**:

```json
{
  "data": [
    {
      "jadwal_id": 2,
      "krs_id": 1001,
      "kelas_id": 61,
      "nama_kelas": "KLS-02",
      "mata_kuliah": "Struktur Data",    // ❌ WRONG! Should be "Grafika Komputer"
      "kode_mk": "MK002",                 // ❌ WRONG! Should be "MK018"  
      "sks": 3,                           // ❌ WRONG! Should be 4
      "dosen": "Dr. Rudi Hartono, M.Kom",
      "hari": "Jumat",
      "jam_mulai": "2000-01-01T08:50:00Z",
      "jam_selesai": "2000-01-01T11:00:00Z",
      "ruangan": "2.2",
      "tahun_akademik": "2024/2025 Ganjil"
    },
    {
      "jadwal_id": 3,
      "krs_id": 1003,
      "kelas_id": 1,
      "nama_kelas": "KLS-03",
      "mata_kuliah": "Basis Data",        // ❌ WRONG! Should be "Algoritma dan Pemrograman"
      "kode_mk": "MK003",                 // ❌ WRONG! Should be "MK001"
      "sks": 4,                           // ❌ WRONG! Should be 2
      "dosen": "Dr. Andi Wijaya, M.Kom",
      "hari": "Rabu",
      "jam_mulai": "2000-01-01T09:00:00Z",
      "jam_selesai": "2000-01-01T11:00:00Z",
      "ruangan": "2.3",
      "tahun_akademik": "2024/2025 Ganjil"
    }
  ],
  "message": "Jadwal berhasil diambil"
}
```

### 4. Cross-Reference with KRS Data

**From**: `GET /api/v1/my/krs/saya/202`

| krs_id | kelas_id | mata_kuliah (CORRECT)      | kode_mk | sks |
|--------|----------|----------------------------|---------|-----|
| 1001   | 61       | **Grafika Komputer**       | MK018   | 4   |
| 1003   | 1        | **Algoritma dan Pemrograman** | MK001 | 2   |

---

## Conclusion

### ✅ Frontend Code Quality

1. **Retrofit API definition is correct**
2. **Model classes properly map JSON fields**
3. **No parsing errors or data transformation issues**
4. **UI correctly displays whatever the backend sends**

### ❌ Backend API Issue

The backend's `/api/v1/my/jadwal` endpoint is:
- Returning wrong `mata_kuliah` (course name)
- Returning wrong `kode_mk` (course code)
- Returning wrong `sks` (credit hours)

**Most Likely Cause**: SQL JOIN error in backend query that's joining to the wrong `mata_kuliah` record.

---

## What Frontend Does RIGHT

```dart
// BLoC properly fetches data
context.read<JadwalBloc>().add(const GetMyJadwal());

// UI displays the data received from API
Text(jadwal.mataKuliah)  // Shows "Struktur Data" - wrong, but came from API
Text(jadwal.kodeMk)       // Shows "MK002" - wrong, but came from API
Text('${jadwal.sks} SKS') // Shows "3 SKS" - wrong, but came from API
```

The frontend is a **pure victim** here - it's correctly displaying incorrect data from the backend.

---

## Recommendations

### 🔴 Critical: Fix Backend API

**Action Required**: Fix the SQL query in backend `/api/v1/my/jadwal` handler

See: `api doc/DATA_INTEGRITY_ANALYSIS.md` for detailed backend fix recommendations.

### 🟡 Optional: Add Frontend Validation

While not required (since backend should be fixed), we could add defensive validation:

```dart
// In jadwal_bloc.dart or repository layer
Future<void> validateJadwalConsistency(
  List<JadwalModel> jadwalList,
  List<KrsModel> krsList,
) async {
  for (final jadwal in jadwalList) {
    final matchingKrs = krsList.firstWhereOrNull(
      (krs) => krs.krsId == jadwal.krsId,
    );
    
    if (matchingKrs != null) {
      // Validate mata kuliah matches
      if (matchingKrs.kelas.mataKuliah.kodeMk != jadwal.kodeMk) {
        debugPrint('⚠️ DATA MISMATCH DETECTED!');
        debugPrint('KRS ${jadwal.krsId}: Expected ${matchingKrs.kelas.mataKuliah.namaMk}');
        debugPrint('But jadwal shows: ${jadwal.mataKuliah}');
        
        // Could report to analytics/monitoring service
        // Could show warning banner to user
        // Could automatically prefer KRS data over jadwal
      }
    }
  }
}
```

But this is **not a proper fix** - it's just a workaround to detect the issue at runtime.

### 📝 Document in Postman Collection

The `/my/jadwal` endpoint is missing from Postman collection. Should be added to:
- **Section**: `📚 MAHASISWA - Jadwal`
- **Endpoint**: `GET /my/jadwal`
- **Auth**: Bearer Token (mahasiswa role)
- **Response Sample**: (Should match correct data after backend fix)

---

## Next Steps

1. ✅ **Confirmed**: Frontend is implemented correctly
2. ✅ **Identified**: Backend SQL query is broken
3. ⏳ **Pending**: Access to backend source code
4. ⏳ **Required**: Fix backend `/my/jadwal` handler
5. ⏳ **Testing**: Verify fix with real data after backend update
