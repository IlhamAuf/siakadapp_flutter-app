import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../data/models/absensi_model.dart';
import '../../domain/entities/absensi.dart';
import '../../domain/repositories/absensi_repository.dart';
import '../../data/models/pertemuan_model.dart';

part 'absensi_event.dart';
part 'absensi_state.dart';

@injectable
class AbsensiBloc extends Bloc<AbsensiEvent, AbsensiState> {
  final AbsensiRepository repository;

  AbsensiBloc(this.repository) : super(AbsensiInitial()) {
    on<LoadAbsensiByKrs>(_onLoadAbsensiByKrs);
    on<LoadAbsensiStats>(_onLoadAbsensiStats);
    on<CreateAbsensi>(_onCreateAbsensi);
    on<LoadAvailablePertemuan>(_onLoadAvailablePertemuan);
  }

  Future<void> _onLoadAbsensiByKrs(
    LoadAbsensiByKrs event,
    Emitter<AbsensiState> emit,
  ) async {
    emit(AbsensiLoading());
    
    final historyResult = await repository.getAbsensiByKrs(event.krsId);

    historyResult.fold(
      (failure) => emit(AbsensiFailure(failure.message)),
      (absensiList) => emit(AbsensiByKrsLoaded(absensiList)),
    );
  }

  Future<void> _onLoadAbsensiStats(
    LoadAbsensiStats event,
    Emitter<AbsensiState> emit,
  ) async {
    // Preserve existing pertemuan list if available
    final currentState = state;
    List<PertemuanModel> existingPertemuan = [];
    if (currentState is AbsensiDataLoaded) {
      existingPertemuan = currentState.pertemuanList;
    }
    
    final result = await repository.getAbsensiStats(tahunAkademikId: event.tahunAkademikId);
    result.fold(
      (failure) => emit(AbsensiFailure(failure.message)),
      (stats) => emit(AbsensiDataLoaded(stats: stats, pertemuanList: existingPertemuan)),
    );
  }

  Future<void> _onCreateAbsensi(
    CreateAbsensi event,
    Emitter<AbsensiState> emit,
  ) async {
    emit(AbsensiLoading());
    final result = await repository.absenMasuk(event.absensi);
    result.fold(
      (failure) => emit(AbsensiFailure(failure.message)),
      (_) => emit(AbsensiCreated()),
    );
  }

  Future<void> _onLoadAvailablePertemuan(
    LoadAvailablePertemuan event,
    Emitter<AbsensiState> emit,
  ) async {
    // Preserve existing stats if available
    final currentState = state;
    AbsensiStatsModel? existingStats;
    if (currentState is AbsensiDataLoaded) {
      existingStats = currentState.stats;
    }
    
    emit(AbsensiLoading());
    final result = await repository.getAvailablePertemuan();
    result.fold(
      (failure) => emit(AbsensiFailure(failure.message)),
      (pertemuanList) => emit(AbsensiDataLoaded(stats: existingStats, pertemuanList: pertemuanList)),
    );
  }
}
