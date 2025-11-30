
class MataKuliah {
  final int matakuliahId;
  final String namaMk;
  MataKuliah({required this.matakuliahId, required this.namaMk});
  @override
  String toString() => 'MataKuliah(id: $matakuliahId, name: $namaMk)';
}

class MataKuliahModel {
  final int matakuliahId;
  final String namaMk;
  MataKuliahModel({required this.matakuliahId, required this.namaMk});
  
  MataKuliah toEntity() {
    return MataKuliah(matakuliahId: matakuliahId, namaMk: namaMk);
  }
}

class Kelas {
  final int kelasId;
  final int matakuliahId;
  final String namaKelas;
  final MataKuliah? mataKuliah;
  
  Kelas({
    required this.kelasId,
    required this.matakuliahId,
    required this.namaKelas,
    this.mataKuliah,
  });
  
  @override
  String toString() => 'Kelas(id: $kelasId, mkId: $matakuliahId, mk: $mataKuliah)';
}

class KelasModel extends Kelas {
  KelasModel({
    required int kelasId,
    required int matakuliahId,
    required String namaKelas,
    MataKuliah? mataKuliah,
  }) : super(
          kelasId: kelasId,
          matakuliahId: matakuliahId,
          namaKelas: namaKelas,
          mataKuliah: mataKuliah,
        );

  KelasModel copyWith({MataKuliah? mataKuliah}) {
    return KelasModel(
      kelasId: kelasId,
      matakuliahId: matakuliahId,
      namaKelas: namaKelas,
      mataKuliah: mataKuliah ?? this.mataKuliah,
    );
  }
}

class Krs {
  final int krsId;
  final int kelasId;
  final Kelas? kelas;
  final MataKuliah? mataKuliah;
  
  Krs({
    required this.krsId,
    required this.kelasId,
    this.kelas,
    this.mataKuliah,
  });
  
  @override
  String toString() => 'Krs(id: $krsId, kelas: $kelas, mk: $mataKuliah)';
}

class KrsModel extends Krs {
  KrsModel({
    required int krsId,
    required int kelasId,
    Kelas? kelas,
    MataKuliah? mataKuliah,
  }) : super(
          krsId: krsId,
          kelasId: kelasId,
          kelas: kelas,
          mataKuliah: mataKuliah,
        );

  KrsModel copyWith({Kelas? kelas, MataKuliah? mataKuliah}) {
    return KrsModel(
      krsId: krsId,
      kelasId: kelasId,
      kelas: kelas ?? this.kelas,
      mataKuliah: mataKuliah ?? this.mataKuliah,
    );
  }
}

void main() {
  // Mock Data
  final mataKuliahList = [
    MataKuliahModel(matakuliahId: 1, namaMk: "Algoritma"),
    MataKuliahModel(matakuliahId: 2, namaMk: "Struktur Data"),
  ];
  
  final kelasList = [
    KelasModel(kelasId: 1, matakuliahId: 1, namaKelas: "KLS-01"),
    KelasModel(kelasId: 2, matakuliahId: 2, namaKelas: "KLS-02"),
  ];
  
  var krsList = [
    KrsModel(krsId: 100, kelasId: 1),
    KrsModel(krsId: 101, kelasId: 2),
  ];
  
  // Hydration Logic
  final mataKuliahMap = {
    for (var mk in mataKuliahList) mk.matakuliahId: mk
  };
  
  final kelasMap = {
    for (var k in kelasList) k.kelasId: k
  };
  
  print("Before Hydration:");
  krsList.forEach(print);
  
  krsList = krsList.map((krs) {
    var kelas = kelasMap[krs.kelasId];
    
    if (kelas != null) {
      final mataKuliah = mataKuliahMap[kelas.matakuliahId];
      print("Hydrating Kelas ${kelas.kelasId}: Found MK ${mataKuliah?.namaMk}");
      kelas = kelas.copyWith(mataKuliah: mataKuliah?.toEntity());
    }
    
    return krs.copyWith(
      kelas: kelas,
      mataKuliah: kelas?.mataKuliah,
    ) as KrsModel;
  }).toList();
  
  print("\nAfter Hydration:");
  krsList.forEach(print);
}
