part of 'mata_kuliah_bloc.dart';

enum MataKuliahStatus { initial, loading, success, failure }

class MataKuliahState extends Equatable {
  final MataKuliahStatus status;
  final List<MataKuliahModel> mataKuliahList;
  final List<KurikulumModel> kurikulumList;
  final String? message;

  const MataKuliahState({
    this.status = MataKuliahStatus.initial,
    this.mataKuliahList = const [],
    this.kurikulumList = const [],
    this.message,
  });

  MataKuliahState copyWith({
    MataKuliahStatus? status,
    List<MataKuliahModel>? mataKuliahList,
    List<KurikulumModel>? kurikulumList,
    String? message,
  }) {
    return MataKuliahState(
      status: status ?? this.status,
      mataKuliahList: mataKuliahList ?? this.mataKuliahList,
      kurikulumList: kurikulumList ?? this.kurikulumList,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, mataKuliahList, kurikulumList, message];
}
