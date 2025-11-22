part of 'mahasiswa_bloc.dart';

enum MahasiswaStatus { initial, loading, success, failure }

class MahasiswaState extends Equatable {
  final MahasiswaStatus status;
  final List<MahasiswaModel> mahasiswaList;
  final List<ProgramStudiModel> prodiList;
  final List<DosenModel> dosenList;
  final String? message;

  const MahasiswaState({
    this.status = MahasiswaStatus.initial,
    this.mahasiswaList = const [],
    this.prodiList = const [],
    this.dosenList = const [],
    this.message,
  });

  MahasiswaState copyWith({
    MahasiswaStatus? status,
    List<MahasiswaModel>? mahasiswaList,
    List<ProgramStudiModel>? prodiList,
    List<DosenModel>? dosenList,
    String? message,
  }) {
    return MahasiswaState(
      status: status ?? this.status,
      mahasiswaList: mahasiswaList ?? this.mahasiswaList,
      prodiList: prodiList ?? this.prodiList,
      dosenList: dosenList ?? this.dosenList,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, mahasiswaList, prodiList, dosenList, message];
}
