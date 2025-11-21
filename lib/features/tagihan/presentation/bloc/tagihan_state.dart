import 'package:equatable/equatable.dart';
import '../../domain/entities/tagihan.dart';

abstract class TagihanState extends Equatable {
  const TagihanState();

  @override
  List<Object> get props => [];
}

class TagihanInitial extends TagihanState {}

class TagihanLoading extends TagihanState {}

class TagihanLoaded extends TagihanState {
  final List<Tagihan> tagihanList;

  const TagihanLoaded(this.tagihanList);

  @override
  List<Object> get props => [tagihanList];
}

class TagihanSuccess extends TagihanState {
  final String message;

  const TagihanSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class TagihanError extends TagihanState {
  final String message;

  const TagihanError(this.message);

  @override
  List<Object> get props => [message];
}
