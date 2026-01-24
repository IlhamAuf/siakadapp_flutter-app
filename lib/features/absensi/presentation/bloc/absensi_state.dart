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

  const AbsensiByKrsLoaded(this.absensiList);

  @override
  List<Object?> get props => [absensiList];
}

class AbsensiStatsLoaded extends AbsensiState {
  final AbsensiStatsModel stats;

  const AbsensiStatsLoaded(this.stats);

  @override
  List<Object?> get props => [stats];
}

class AbsensiCreated extends AbsensiState {}

class AvailablePertemuanLoaded extends AbsensiState {
  final List<PertemuanModel> pertemuanList;

  const AvailablePertemuanLoaded(this.pertemuanList);

  @override
  List<Object?> get props => [pertemuanList];
}


class AbsensiDataLoaded extends AbsensiState {
  final AbsensiStatsModel? stats;
  final List<PertemuanModel> pertemuanList;

  const AbsensiDataLoaded({
    this.stats,
    this.pertemuanList = const [],
  });

  AbsensiDataLoaded copyWith({
    AbsensiStatsModel? stats,
    List<PertemuanModel>? pertemuanList,
  }) {
    return AbsensiDataLoaded(
      stats: stats ?? this.stats,
      pertemuanList: pertemuanList ?? this.pertemuanList,
    );
  }

  @override
  List<Object?> get props => [stats, pertemuanList];
}

class AbsensiFailure extends AbsensiState {
  final String message;

  const AbsensiFailure(this.message);

  @override
  List<Object?> get props => [message];
}
