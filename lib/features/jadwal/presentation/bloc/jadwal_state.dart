part of 'jadwal_bloc.dart';

enum JadwalStatus { initial, loading, success, failure }

class JadwalState extends Equatable {
  final JadwalStatus status;
  final List<JadwalModel> jadwalList;
  final String? message;

  const JadwalState({
    this.status = JadwalStatus.initial,
    this.jadwalList = const [],
    this.message,
  });

  JadwalState copyWith({
    JadwalStatus? status,
    List<JadwalModel>? jadwalList,
    String? message,
  }) {
    return JadwalState(
      status: status ?? this.status,
      jadwalList: jadwalList ?? this.jadwalList,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, jadwalList, message];
}
