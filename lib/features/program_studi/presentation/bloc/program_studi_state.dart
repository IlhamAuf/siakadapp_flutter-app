part of 'program_studi_bloc.dart';

enum ProgramStudiStatus { initial, loading, success, failure }

class ProgramStudiState extends Equatable {
  final ProgramStudiStatus status;
  final List<ProgramStudiModel> prodiList;
  final List<FakultasModel> fakultasList;
  final String? message;

  const ProgramStudiState({
    this.status = ProgramStudiStatus.initial,
    this.prodiList = const [],
    this.fakultasList = const [],
    this.message,
  });

  ProgramStudiState copyWith({
    ProgramStudiStatus? status,
    List<ProgramStudiModel>? prodiList,
    List<FakultasModel>? fakultasList,
    String? message,
  }) {
    return ProgramStudiState(
      status: status ?? this.status,
      prodiList: prodiList ?? this.prodiList,
      fakultasList: fakultasList ?? this.fakultasList,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, prodiList, fakultasList, message];
}
