import 'package:equatable/equatable.dart';
import '../../domain/entities/krs.dart';

abstract class KrsState extends Equatable {
  const KrsState();

  @override
  List<Object> get props => [];
}

class KrsInitial extends KrsState {}

class KrsLoading extends KrsState {}

class KrsLoaded extends KrsState {
  final List<Krs> krsList;

  const KrsLoaded(this.krsList);

  @override
  List<Object> get props => [krsList];
}

class KrsSuccess extends KrsState {
  final String message;

  const KrsSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class KrsError extends KrsState {
  final String message;

  const KrsError(this.message);

  @override
  List<Object> get props => [message];
}
