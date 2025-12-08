# Data Integrity Analysis: Jadwal/KRS Mismatch

> [!CAUTION]
> **Critical Data Integrity Issue**: Student schedules are displaying incorrect course information that doesn't match their KRS enrollment. This is a **HIGH PRIORITY** bug that affects academic data accuracy.

## 🔴 Problem Statement

Mahasiswa **Budi Santosor** (mahasiswa_id: 202, NIM: 2024010005) is receiving **incorrect mata kuliah information** in their jadwal (schedule), which doesn't match their actual KRS (course enrollment) data.

---

## 📊 Evidence

### Student's Actual KRS Enrollment
From `GET /api/v1/my/krs/saya/202` response:

| krs_id | mata_kuliah                 | kode_mk | sks | Status      |
|--------|----------------------------|---------|-----|-------------|
| 1001   | **Grafika Komputer**       | MK018   | 4   | Disetujui   |
| 1002   | Kuliah Kerja Nyata         | MK059   | 3   | Disetujui   |
| 1003   | **Algoritma dan Pemrograman** | MK001 | 2   | Disetujui   |
| 1004   | Pemrograman Web            | MK004   | 2   | Disetujui   |
| 1005   | Rekayasa Perangkat Lunak   | MK009   | 4   | Menunggu    |

### Student's Jadwal (Schedule) - **INCORRECT DATA**
From `GET /api/v1/my/jadwal` response:

| jadwal_id | krs_id | mata_kuliah         | kode_mk | sks | hari  |
|-----------|--------|---------------------|---------|-----|-------|
| 2         | 1001   | ❌ **Struktur Data** | MK002   | 3   | Jumat |
| 3         | 1003   | ❌ **Basis Data**    | MK003   | 4   | Rabu  |

### ⚠️ Data Mismatch

```diff
KRS_ID 1001:
- Expected: Grafika Komputer (MK018, 4 SKS)
+ Received: Struktur Data (MK002, 3 SKS)

KRS_ID 1003:
- Expected: Algoritma dan Pemrograman (MK001, 2 SKS)
+ Received: Basis Data (MK003, 4 SKS)
```

---

## 🔍 Root Cause Analysis

### Possible Causes

#### 1. **Incorrect JOIN Query** (Most Likely)
The `/api/v1/my/jadwal` endpoint likely has a **faulty SQL JOIN** that's mixing up mata kuliah data.

**Problematic Query Pattern:**
```sql
-- WRONG: This could join to wrong mata_kuliah
SELECT 
  j.jadwal_id,
  k.krs_id,
  mk.nama_mk,      -- ❌ Joining to wrong mata_kuliah!
  mk.kode_mk,
  mk.sks
FROM jadwal j
JOIN krs k ON j.kelas_id = k.kelas_id  -- ⚠️ Multiple KRS per kelas
JOIN mata_kuliah mk ON j.??? = mk.???  -- ❌ Wrong relationship
WHERE k.mahasiswa_id = ?
```

**Correct Query Should Be:**
```sql
-- CORRECT: Follow proper FK relationships
SELECT 
  j.jadwal_id,
  k.krs_id,
  mk.nama_mk,
  mk.kode_mk,
  mk.sks
FROM krs k
JOIN kelas kls ON k.kelas_id = kls.kelas_id
JOIN mata_kuliah mk ON kls.matakuliah_id = mk.matakuliah_id
JOIN jadwal j ON j.kelas_id = kls.kelas_id
WHERE k.mahasiswa_id = ?
  AND k.status_persetujuan = 'Disetujui'
```

#### 2. **Database Schema Issues**
- Foreign key constraints not properly enforced
- Orphaned records in `jadwal` table
- Incorrect `matakuliah_id` references in `kelas` table

#### 3. **Corrupt Seed Data**
The dummy/seed data might have:
- `jadwal` records pointing to wrong `kelas_id`
- `kelas` records with incorrect `matakuliah_id`
- Mismatched data across related tables

#### 4. **Business Logic Error**
The backend handler might be:
- Fetching jadwal independently then trying to match with KRS
- Using incorrect filtering logic
- Caching stale data

---

## 🔬 Database Schema Analysis

### Expected Relationships

```mermaid
erDiagram
    mahasiswa ||--o{ krs : enrolls
    krs }o--|| kelas : "belongs to"
    kelas }o--|| mata_kuliah : teaches
    kelas ||--o{ jadwal : "has schedule"
    
    mahasiswa {
        int mahasiswa_id PK
        string nim
        string nama_mahasiswa
    }
    
    krs {
        int krs_id PK
        int mahasiswa_id FK
        int kelas_id FK
        int tahun_akademik_id FK
        string status_persetujuan
    }
    
    kelas {
        int kelas_id PK
        int matakuliah_id FK
        int tahun_akademik_id FK
        int dosen_id FK
        string nama_kelas
    }
    
    mata_kuliah {
        int matakuliah_id PK
        string kode_mk
        string nama_mk
        int sks
    }
    
    jadwal {
        int jadwal_id PK
        int kelas_id FK
        string hari
        time jam_mulai
        time jam_selesai
        string ruangan
    }
```

### Critical Path
For `/api/v1/my/jadwal` to work correctly:
```
mahasiswa → krs → kelas → mata_kuliah
                   ↓
                 jadwal
```

The query **MUST** follow: `krs.kelas_id → kelas.kelas_id → kelas.matakuliah_id → mata_kuliah.matakuliah_id`

---

## 🔧 Recommended Actions

### High Priority (Backend Fixes)

> [!IMPORTANT]
> These fixes require **backend source code access**. The API is hosted at `https://siakad.yusufsoftware.my.id`.

#### 1. Fix the `/api/v1/my/jadwal` Handler

**File to check**: Likely `handlers/mahasiswa_handler.go` or similar

**Action**: Rewrite the SQL query to properly join through the FK chain:

```go
func (h *MahasiswaHandler) GetMyJadwal(c *gin.Context) {
    mahasiswaID := getUserIDFromToken(c)
    
    query := `
        SELECT 
            j.jadwal_id,
            k.krs_id,
            kls.kelas_id,
            kls.nama_kelas,
            mk.nama_mk as mata_kuliah,
            mk.kode_mk,
            mk.sks,
            d.nama_dosen as dosen,
            j.hari,
            j.jam_mulai,
            j.jam_selesai,
            j.ruangan,
            ta.nama_tahun as tahun_akademik
        FROM krs k
        INNER JOIN kelas kls ON k.kelas_id = kls.kelas_id
        INNER JOIN mata_kuliah mk ON kls.matakuliah_id = mk.matakuliah_id
        INNER JOIN jadwal j ON j.kelas_id = kls.kelas_id
        INNER JOIN dosen d ON kls.dosen_id = d.dosen_id
        INNER JOIN tahun_akademik ta ON k.tahun_akademik_id = ta.tahun_akademik_id
        WHERE k.mahasiswa_id = ?
          AND k.status_persetujuan = 'Disetujui'
        ORDER BY 
            CASE j.hari
                WHEN 'Senin' THEN 1
                WHEN 'Selasa' THEN 2
                WHEN 'Rabu' THEN 3
                WHEN 'Kamis' THEN 4
                WHEN 'Jumat' THEN 5
                WHEN 'Sabtu' THEN 6
                WHEN 'Minggu' THEN 7
            END,
            j.jam_mulai
    `
    
    // Execute query...
}
```

#### 2. Verify Database Integrity

Run these queries to check for issues:

```sql
-- Check if kelas.matakuliah_id matches actual data
SELECT 
    k.kelas_id,
    k.nama_kelas,
    k.matakuliah_id,
    mk.kode_mk,
    mk.nama_mk
FROM kelas k
LEFT JOIN mata_kuliah mk ON k.matakuliah_id = mk.matakuliah_id
WHERE k.kelas_id IN (1, 61);  -- The problematic kelas_ids

-- Check KRS → Kelas → Mata Kuliah chain
SELECT 
    krs.krs_id,
    krs.mahasiswa_id,
    kls.kelas_id,
    kls.nama_kelas,
    kls.matakuliah_id,
    mk.kode_mk,
    mk.nama_mk,
    mk.sks
FROM krs
JOIN kelas kls ON krs.kelas_id = kls.kelas_id
JOIN mata_kuliah mk ON kls.matakuliah_id = mk.matakuliah_id
WHERE krs.mahasiswa_id = 202
ORDER BY krs.krs_id;

-- Check for orphaned jadwal records
SELECT * FROM jadwal WHERE kelas_id NOT IN (SELECT kelas_id FROM kelas);
```

#### 3. Fix Seed Data

If seed data is corrupt, regenerate it:

```sql
-- Example: Fix kelas_id 1 to point to correct matakuliah
UPDATE kelas 
SET matakuliah_id = 1  -- Algoritma dan Pemrograman (MK001)
WHERE kelas_id = 1;

-- Fix kelas_id 61
UPDATE kelas 
SET matakuliah_id = 18  -- Grafika Komputer (MK018)
WHERE kelas_id = 61;
```

### Medium Priority (Testing)

#### Unit Tests
Create tests to validate the jadwal endpoint:

```go
func TestGetMyJadwal_ReturnsCorrectMataKuliah(t *testing.T) {
    // Given: Student with KRS for specific mata_kuliah
    // When: GET /api/v1/my/jadwal
    // Then: Response should match KRS mata_kuliah
}
```

#### Integration Tests
Add integration test to verify data consistency:
```sql
-- Test query: Verify no mismatches
SELECT 
    k.krs_id,
    mk_via_krs.nama_mk as mk_from_krs,
    mk_via_jadwal.nama_mk as mk_from_jadwal
FROM krs k
JOIN kelas kls ON k.kelas_id = kls.kelas_id
JOIN mata_kuliah mk_via_krs ON kls.matakuliah_id = mk_via_krs.matakuliah_id
JOIN jadwal j ON j.kelas_id = kls.kelas_id
JOIN kelas kls2 ON j.kelas_id = kls2.kelas_id
JOIN mata_kuliah mk_via_jadwal ON kls2.matakuliah_id = mk_via_jadwal.matakuliah_id
WHERE mk_via_krs.nama_mk != mk_via_jadwal.nama_mk;  -- Should return 0 rows!
```

### Low Priority (Frontend - Temporary Mitigation)

> [!NOTE]
> Frontend cannot fix the root cause, but can add validation to detect inconsistencies.

Add data validation in the Flutter app:

```dart
// In jadwal_bloc.dart or similar
Future<void> _validateJadwalConsistency(List<Jadwal> jadwalList, List<Krs> krsList) async {
  for (final jadwal in jadwalList) {
    final matchingKrs = krsList.firstWhereOrNull((krs) => krs.krsId == jadwal.krsId);
    
    if (matchingKrs != null) {
      if (matchingKrs.kelas.mataKuliah.kodeMk != jadwal.kodeMk) {
        // Log inconsistency
        debugPrint('⚠️ DATA MISMATCH: KRS ${jadwal.krsId} - '
            'Expected: ${matchingKrs.kelas.mataKuliah.namaMk}, '
            'Got: ${jadwal.mataKuliah}');
        
        // Optionally: Show warning to user
        // Optionally: Report to backend analytics
      }
    }
  }
}
```

---

## 📋 Next Steps

1. **Locate Backend Source Code**
   - Determine if backend code is in a separate repository
   - Get access to backend codebase

2. **Reproduce Issue in Backend**
   - Run the exact query used by `/api/v1/my/jadwal`
   - Compare with correct query

3. **Fix and Test**
   - Implement corrected query
   - Run integration tests
   - Verify with test mahasiswa data

4. **Deploy and Verify**
   - Deploy fixed backend
   - Test with Flutter app
   - Confirm jadwal matches KRS

---

## ❓ Questions for User

1. **Do you have access to the backend source code?**
   - If yes, where is it located?
   - Is it a Go/Gin backend, Laravel, or other framework?

2. **Can you run SQL queries on the production database?**
   - We can verify the data integrity directly

3. **Is there a staging/development environment?**
   - We should test fixes there first

4. **Who maintains the backend at `https://siakad.yusufsoftware.my.id`?**
   - We may need their help to deploy the fix
