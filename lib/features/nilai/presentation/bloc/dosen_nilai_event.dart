part of 'dosen_nilai_bloc.dart';

abstract class DosenNilaiEvent extends Equatable {
  const DosenNilaiEvent();
  
  @override
  List<Object?> get props => [];
}

class LoadNilaiKelas extends DosenNilaiEvent {
  final int kelasId;
  
  const LoadNilaiKelas(this.kelasId);
  
  @override
  List<Object?> get props => [kelasId];
}

class InputNilai extends DosenNilaiEvent {
  final int krsId;
  final double? nilaiTugas;
  final double? nilaiUts;
  final double? nilaiUas;
  
  const InputNilai({
    required this.krsId,
    this.nilaiTugas,
    this.nilaiUts,
    this.nilaiUas,
  });
  
  @override
  List<Object?> get props => [krsId, nilaiTugas, nilaiUts, nilaiUas];
}

class UpdateNilai extends DosenNilaiEvent {
  final int krsId;
  final double? nilaiTugas;
  final double? nilaiUts;
  final double? nilaiUas;
  
  const UpdateNilai({
    required this.krsId,
    this.nilaiTugas,
    this.nilaiUts,
    this.nilaiUas,
  });
  
  @override
  List<Object?> get props => [krsId, nilaiTugas, nilaiUts, nilaiUas];
}

class BulkInputNilai extends DosenNilaiEvent {
  final List<NilaiInputData> nilaiList;
  
  const BulkInputNilai(this.nilaiList);
  
  @override
  List<Object?> get props => [nilaiList];
}

class LoadGradingPolicy extends DosenNilaiEvent {
  final int kelasId;

  const LoadGradingPolicy(this.kelasId);

  @override
  List<Object?> get props => [kelasId];
}

class UpdateGradingPolicy extends DosenNilaiEvent {
  final int kelasId;
  final GradingPolicyModel policy;

  const UpdateGradingPolicy({
    required this.kelasId,
    required this.policy,
  });

  @override
  List<Object?> get props => [kelasId, policy];
}
