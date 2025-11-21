import 'package:equatable/equatable.dart';
import '../../domain/entities/pembayaran.dart';

abstract class PembayaranState extends Equatable {
  const PembayaranState();

  @override
  List<Object> get props => [];
}

class PembayaranInitial extends PembayaranState {}

class PembayaranLoading extends PembayaranState {}

class PembayaranLoaded extends PembayaranState {
  final List<Pembayaran> pembayaranList;

  const PembayaranLoaded(this.pembayaranList);

  @override
  List<Object> get props => [pembayaranList];
}

class PembayaranError extends PembayaranState {
  final String message;

  const PembayaranError(this.message);

  @override
  List<Object> get props => [message];
}
