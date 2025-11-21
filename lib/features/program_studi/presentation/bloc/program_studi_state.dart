part of 'program_studi_bloc.dart';

abstract class ProgramStudiState extends Equatable {
  const ProgramStudiState();

  @override
  List<Object?> get props => [];
}

class ProgramStudiInitial extends ProgramStudiState {}

class ProgramStudiLoading extends ProgramStudiState {}

class ProgramStudiLoaded extends ProgramStudiState {
  final List<ProgramStudiModel> prodiList;

  const ProgramStudiLoaded(this.prodiList);

  @override
  List<Object?> get props => [prodiList];
}

class ProgramStudiFormReady extends ProgramStudiState {
  final List<FakultasModel> fakultasList;

  const ProgramStudiFormReady({required this.fakultasList});

  ProgramStudiFormReady copyWith({List<FakultasModel>? fakultasList}) {
    return ProgramStudiFormReady(
      fakultasList: fakultasList ?? this.fakultasList,
    );
  }

  @override
  List<Object?> get props => [fakultasList];
}

class ProgramStudiOperationSuccess extends ProgramStudiState {
  final String message;

  const ProgramStudiOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class ProgramStudiError extends ProgramStudiState {
  final String message;

  const ProgramStudiError(this.message);

  @override
  List<Object?> get props => [message];
}
