part of 'kurikulum_bloc.dart';

abstract class KurikulumState extends Equatable {
  const KurikulumState();

  @override
  List<Object?> get props => [];
}

class KurikulumInitial extends KurikulumState {}

class KurikulumLoading extends KurikulumState {}

class KurikulumLoaded extends KurikulumState {
  final List<KurikulumModel> kurikulumList;

  const KurikulumLoaded(this.kurikulumList);

  @override
  List<Object?> get props => [kurikulumList];
}

class KurikulumFormReady extends KurikulumState {
  final List<ProgramStudiModel> prodiList;

  const KurikulumFormReady({required this.prodiList});

  KurikulumFormReady copyWith({List<ProgramStudiModel>? prodiList}) {
    return KurikulumFormReady(
      prodiList: prodiList ?? this.prodiList,
    );
  }

  @override
  List<Object?> get props => [prodiList];
}

class KurikulumOperationSuccess extends KurikulumState {
  final String message;

  const KurikulumOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class KurikulumError extends KurikulumState {
  final String message;

  const KurikulumError(this.message);

  @override
  List<Object?> get props => [message];
}
