part of 'mata_kuliah_bloc.dart';

abstract class MataKuliahState extends Equatable {
  const MataKuliahState();

  @override
  List<Object?> get props => [];
}

class MataKuliahInitial extends MataKuliahState {}

class MataKuliahLoading extends MataKuliahState {}

class MataKuliahLoaded extends MataKuliahState {
  final List<MataKuliahModel> mataKuliahList;

  const MataKuliahLoaded(this.mataKuliahList);

  @override
  List<Object?> get props => [mataKuliahList];
}

class MataKuliahFormReady extends MataKuliahState {
  final List<KurikulumModel> kurikulumList;

  const MataKuliahFormReady({required this.kurikulumList});

  MataKuliahFormReady copyWith({List<KurikulumModel>? kurikulumList}) {
    return MataKuliahFormReady(
      kurikulumList: kurikulumList ?? this.kurikulumList,
    );
  }

  @override
  List<Object?> get props => [kurikulumList];
}

class MataKuliahOperationSuccess extends MataKuliahState {
  final String message;

  const MataKuliahOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class MataKuliahError extends MataKuliahState {
  final String message;

  const MataKuliahError(this.message);

  @override
  List<Object?> get props => [message];
}
