import 'package:equatable/equatable.dart';
import '../../domain/entities/tagihan.dart';

abstract class TagihanEvent extends Equatable {
  const TagihanEvent();

  @override
  List<Object?> get props => [];
}

class LoadTagihan extends TagihanEvent {
  const LoadTagihan();
}

class LoadPembayaranHistory extends TagihanEvent {
  const LoadPembayaranHistory();
}
