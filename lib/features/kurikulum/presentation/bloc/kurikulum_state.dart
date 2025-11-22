part of 'kurikulum_bloc.dart';

enum KurikulumStatus { initial, loading, success, failure }

class KurikulumState extends Equatable {
  final KurikulumStatus status;
  final List<KurikulumModel> kurikulumList;
  final List<ProgramStudiModel> prodiList;
  final String? message;

  const KurikulumState({
    this.status = KurikulumStatus.initial,
    this.kurikulumList = const [],
    this.prodiList = const [],
    this.message,
  });

  KurikulumState copyWith({
    KurikulumStatus? status,
    List<KurikulumModel>? kurikulumList,
    List<ProgramStudiModel>? prodiList,
    String? message,
  }) {
    return KurikulumState(
      status: status ?? this.status,
      kurikulumList: kurikulumList ?? this.kurikulumList,
      prodiList: prodiList ?? this.prodiList,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, kurikulumList, prodiList, message];
}
