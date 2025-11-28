part of 'berita_bloc.dart';

enum BeritaStatus { initial, loading, success, failure }

class BeritaState extends Equatable {
  final BeritaStatus status;
  final List<Berita> beritaList;
  final String? message;

  const BeritaState({
    this.status = BeritaStatus.initial,
    this.beritaList = const [],
    this.message,
  });

  BeritaState copyWith({
    BeritaStatus? status,
    List<Berita>? beritaList,
    String? message,
  }) {
    return BeritaState(
      status: status ?? this.status,
      beritaList: beritaList ?? this.beritaList,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, beritaList, message];
}
