part of 'fakultas_bloc.dart';

abstract class FakultasState extends Equatable {
  const FakultasState();

  @override
  List<Object?> get props => [];
}

class FakultasInitial extends FakultasState {}

class FakultasLoading extends FakultasState {}

class FakultasLoaded extends FakultasState {
  final List<FakultasModel> fakultasList;

  const FakultasLoaded(this.fakultasList);

  @override
  List<Object?> get props => [fakultasList];
}

class FakultasOperationSuccess extends FakultasState {
  final String message;

  const FakultasOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class FakultasError extends FakultasState {
  final String message;

  const FakultasError(this.message);

  @override
  List<Object?> get props => [message];
}
