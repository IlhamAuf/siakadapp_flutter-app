part of 'berita_bloc.dart';

enum BeritaStatus { initial, loading, success, failure }
enum BeritaFormStatus { initial, loading, success, failure }

class BeritaState extends Equatable {
  final BeritaStatus status;
  final BeritaFormStatus formStatus;
  final List<Berita> beritaList;
  final String? message;

  const BeritaState({
    this.status = BeritaStatus.initial,
    this.formStatus = BeritaFormStatus.initial,
    this.beritaList = const [],
    this.message,
  });

  BeritaState copyWith({
    BeritaStatus? status,
    BeritaFormStatus? formStatus,
    List<Berita>? beritaList,
    String? message,
  }) {
    return BeritaState(
      status: status ?? this.status,
      formStatus: formStatus ?? this.formStatus,
      beritaList: beritaList ?? this.beritaList,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, formStatus, beritaList, message];
}
