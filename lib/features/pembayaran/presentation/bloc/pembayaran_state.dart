import 'package:equatable/equatable.dart';
import '../../domain/entities/pembayaran.dart';
import '../../../mahasiswa/data/models/mahasiswa_model.dart';
import '../../../tagihan/domain/entities/tagihan.dart';

enum PembayaranStatus { initial, loading, loaded, formReady, success, failure }

class PembayaranState extends Equatable {
  final PembayaranStatus status;
  final List<Pembayaran> pembayaranList;
  final List<MahasiswaModel> mahasiswaList;
  final List<Tagihan> tagihanList;
  final String message;

  const PembayaranState({
    this.status = PembayaranStatus.initial,
    this.pembayaranList = const [],
    this.mahasiswaList = const [],
    this.tagihanList = const [],
    this.message = '',
  });

  PembayaranState copyWith({
    PembayaranStatus? status,
    List<Pembayaran>? pembayaranList,
    List<MahasiswaModel>? mahasiswaList,
    List<Tagihan>? tagihanList,
    String? message,
  }) {
    return PembayaranState(
      status: status ?? this.status,
      pembayaranList: pembayaranList ?? this.pembayaranList,
      mahasiswaList: mahasiswaList ?? this.mahasiswaList,
      tagihanList: tagihanList ?? this.tagihanList,
      message: message ?? this.message,
    );
  }

  @override
  List<Object> get props => [status, pembayaranList, mahasiswaList, tagihanList, message];
}

class PembayaranInitial extends PembayaranState {}
class PembayaranLoading extends PembayaranState {}
class PembayaranLoaded extends PembayaranState {
  const PembayaranLoaded(List<Pembayaran> pembayaranList) : super(status: PembayaranStatus.loaded, pembayaranList: pembayaranList);
}
class PembayaranSuccess extends PembayaranState {
  const PembayaranSuccess(String message) : super(status: PembayaranStatus.success, message: message);
}
class PembayaranError extends PembayaranState {
  const PembayaranError(String message) : super(status: PembayaranStatus.failure, message: message);
}
