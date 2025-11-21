import 'package:equatable/equatable.dart';
import '../../domain/entities/pembayaran.dart';

abstract class PembayaranEvent extends Equatable {
  const PembayaranEvent();

  @override
  List<Object> get props => [];
}

class GetPembayaranList extends PembayaranEvent {}
