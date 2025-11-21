import 'package:equatable/equatable.dart';
import '../../domain/entities/tagihan.dart';

abstract class TagihanEvent extends Equatable {
  const TagihanEvent();

  @override
  List<Object> get props => [];
}

class GetTagihanList extends TagihanEvent {}

class CreateTagihanEvent extends TagihanEvent {
  final Tagihan tagihan;

  const CreateTagihanEvent(this.tagihan);

  @override
  List<Object> get props => [tagihan];
}
