part of 'mahasiswa_bloc.dart';

abstract class MahasiswaState extends Equatable {
  const MahasiswaState();

  @override
  List<Object?> get props => [];
}

class MahasiswaInitial extends MahasiswaState {}

class MahasiswaLoading extends MahasiswaState {}

class MahasiswaLoaded extends MahasiswaState {
  final List<MahasiswaModel> mahasiswaList;

  const MahasiswaLoaded(this.mahasiswaList);

  @override
  List<Object?> get props => [mahasiswaList];
}

class MahasiswaFormReady extends MahasiswaState {
  final List<ProgramStudiModel> prodiList;
  final List<DosenModel> dosenList;

  const MahasiswaFormReady({
    required this.prodiList,
    required this.dosenList,
  });

  @override
  List<Object?> get props => [prodiList, dosenList];
}

class MahasiswaOperationSuccess extends MahasiswaState {
  final String message;

  const MahasiswaOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class MahasiswaError extends MahasiswaState {
  final String message;

  const MahasiswaError(this.message);

  @override
  List<Object?> get props => [message];
}
