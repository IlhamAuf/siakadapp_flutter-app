import 'package:equatable/equatable.dart';
import '../../domain/entities/nilai.dart';

enum NilaiStatus { initial, loading, success, failure }

class NilaiState extends Equatable {
  final NilaiStatus status;
  final List<Nilai> nilaiList;
  final KHS? khs;
  final Transkrip? transkrip;
  final String? message;

  const NilaiState({
    this.status = NilaiStatus.initial,
    this.nilaiList = const [],
    this.khs,
    this.transkrip,
    this.message,
  });

  NilaiState copyWith({
    NilaiStatus? status,
    List<Nilai>? nilaiList,
    KHS? khs,
    Transkrip? transkrip,
    String? message,
  }) {
    return NilaiState(
      status: status ?? this.status,
      nilaiList: nilaiList ?? this.nilaiList,
      khs: khs ?? this.khs,
      transkrip: transkrip ?? this.transkrip,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, nilaiList, khs, transkrip, message];
}
