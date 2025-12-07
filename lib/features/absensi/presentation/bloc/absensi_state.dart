part of 'absensi_bloc.dart';



abstract class AbsensiState extends Equatable {
  const AbsensiState();

  @override
  List<Object?> get props => [];
}

class AbsensiInitial extends AbsensiState {}

class AbsensiLoading extends AbsensiState {}

class AbsensiByKrsLoaded extends AbsensiState {
  final List<AbsensiModel> absensiList;
  final NextMeeting? nextMeeting;

  const AbsensiByKrsLoaded(this.absensiList, {this.nextMeeting});

  @override
  List<Object?> get props => [absensiList, nextMeeting];
}

class AbsensiStatsLoaded extends AbsensiState {
  final AbsensiStatsModel stats;

  const AbsensiStatsLoaded(this.stats);

  @override
  List<Object?> get props => [stats];
}

class AbsensiCreated extends AbsensiState {}

class NextMeetingLoaded extends AbsensiState {
  final NextMeeting nextMeeting;

  const NextMeetingLoaded(this.nextMeeting);

  @override
  List<Object?> get props => [nextMeeting];
}

class AbsensiFailure extends AbsensiState {
  final String message;

  const AbsensiFailure(this.message);

  @override
  List<Object?> get props => [message];
}
