import 'package:equatable/equatable.dart';
import '../../domain/entities/pembayaran.dart';

abstract class PembayaranEvent extends Equatable {
  const PembayaranEvent();

  @override
  List<Object> get props => [];
}

class GetPembayaranList extends PembayaranEvent {}

class LoadPembayaranForm extends PembayaranEvent {}

class CreatePembayaranEvent extends PembayaranEvent {
  final Pembayaran pembayaran;

  const CreatePembayaranEvent(this.pembayaran);

  @override
  List<Object> get props => [pembayaran];
}
