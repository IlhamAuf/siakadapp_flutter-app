part of 'dosen_bloc.dart';

abstract class DosenState extends Equatable {
  const DosenState();

  @override
  List<Object?> get props => [];
}

class DosenInitial extends DosenState {}

class DosenLoading extends DosenState {}

class DosenLoaded extends DosenState {
  final List<DosenModel> dosenList;

  const DosenLoaded(this.dosenList);

  @override
  List<Object?> get props => [dosenList];
}

class DosenFormReady extends DosenState {
  final List<ProgramStudiModel> prodiList;

  const DosenFormReady({required this.prodiList});

  DosenFormReady copyWith({List<ProgramStudiModel>? prodiList}) {
    return DosenFormReady(
      prodiList: prodiList ?? this.prodiList,
    );
  }

  @override
  List<Object?> get props => [prodiList];
}

class DosenOperationSuccess extends DosenState {
  final String message;

  const DosenOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class DosenError extends DosenState {
  final String message;

  const DosenError(this.message);

  @override
  List<Object?> get props => [message];
}
