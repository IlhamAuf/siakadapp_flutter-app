part of 'dosen_bloc.dart';

enum DosenStatus { initial, loading, success, failure }

class DosenState extends Equatable {
  final DosenStatus status;
  final List<DosenModel> dosenList;
  final List<ProgramStudiModel> prodiList;
  final String? message;

  const DosenState({
    this.status = DosenStatus.initial,
    this.dosenList = const [],
    this.prodiList = const [],
    this.message,
  });

  DosenState copyWith({
    DosenStatus? status,
    List<DosenModel>? dosenList,
    List<ProgramStudiModel>? prodiList,
    String? message,
  }) {
    return DosenState(
      status: status ?? this.status,
      dosenList: dosenList ?? this.dosenList,
      prodiList: prodiList ?? this.prodiList,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, dosenList, prodiList, message];
}
