import 'package:equatable/equatable.dart';
import '../../domain/entities/tagihan.dart';

enum TagihanStatus { initial, loading, success, failure }

class TagihanState extends Equatable {
  final TagihanStatus status;
  final List<Tagihan> tagihanList;
  final List<PembayaranHistory> historyList;
  final String? message;

  const TagihanState({
    this.status = TagihanStatus.initial,
    this.tagihanList = const [],
    this.historyList = const [],
    this.message,
  });

  TagihanState copyWith({
    TagihanStatus? status,
    List<Tagihan>? tagihanList,
    List<PembayaranHistory>? historyList,
    String? message,
  }) {
    return TagihanState(
      status: status ?? this.status,
      tagihanList: tagihanList ?? this.tagihanList,
      historyList: historyList ?? this.historyList,
      message: message ?? this.message,
    );
  }

  double get totalTagihan => tagihanList.fold(0, (sum, item) => sum + item.jumlah);
  double get totalDibayar => tagihanList
      .where((item) => item.statusBayar == 'Lunas')
      .fold(0, (sum, item) => sum + item.jumlah);
  double get totalBelumDibayar => tagihanList
      .where((item) => item.statusBayar != 'Lunas')
      .fold(0, (sum, item) => sum + item.jumlah);

  @override
  List<Object?> get props => [status, tagihanList, historyList, message];
}
