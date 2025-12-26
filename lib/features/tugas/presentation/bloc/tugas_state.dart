part of 'tugas_bloc.dart';

enum TugasStatus { initial, loading, success, failure }

class TugasState extends Equatable {
  final TugasStatus status;
  final List<Tugas> tugasList;
  final List<Krs> krsList;
  final Map<int, List<Tugas>> tugasByKelas;
  final Map<int, TugasStatus> classStatus;
  final String? message;
  final int totalTugas;
  final int pendingTugas;
  final int completedTugas;

  const TugasState({
    this.status = TugasStatus.initial,
    this.tugasList = const [],
    this.krsList = const [],
    this.tugasByKelas = const {},
    this.classStatus = const {},
    this.message,
    this.totalTugas = 0,
    this.pendingTugas = 0,
    this.completedTugas = 0,
  });

  TugasState copyWith({
    TugasStatus? status,
    List<Tugas>? tugasList,
    List<Krs>? krsList,
    Map<int, List<Tugas>>? tugasByKelas,
    Map<int, TugasStatus>? classStatus,
    String? message,
    int? totalTugas,
    int? pendingTugas,
    int? completedTugas,
  }) {
    return TugasState(
      status: status ?? this.status,
      tugasList: tugasList ?? this.tugasList,
      krsList: krsList ?? this.krsList,
      tugasByKelas: tugasByKelas ?? this.tugasByKelas,
      classStatus: classStatus ?? this.classStatus,
      message: message,
      totalTugas: totalTugas ?? this.totalTugas,
      pendingTugas: pendingTugas ?? this.pendingTugas,
      completedTugas: completedTugas ?? this.completedTugas,
    );
  }

  @override
  List<Object?> get props => [
        status,
        tugasList,
        krsList,
        tugasByKelas,
        classStatus,
        message,
        totalTugas,
        pendingTugas,
        completedTugas,
      ];
}
