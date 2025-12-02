import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../data/models/jadwal_model.dart';
import '../../domain/repositories/jadwal_repository.dart';

part 'jadwal_event.dart';
part 'jadwal_state.dart';

@injectable
class JadwalBloc extends Bloc<JadwalEvent, JadwalState> {
  final JadwalRepository repository;

  JadwalBloc(this.repository) : super(const JadwalState()) {
    on<LoadJadwal>(_onLoadJadwal);
  }

  Future<void> _onLoadJadwal(
    LoadJadwal event,
    Emitter<JadwalState> emit,
  ) async {
    emit(state.copyWith(status: JadwalStatus.loading));
    final result = await repository.getMyJadwal();
    result.fold(
      (failure) => emit(state.copyWith(
        status: JadwalStatus.failure,
        message: failure.message,
      )),
      (data) => emit(state.copyWith(
        status: JadwalStatus.success,
        jadwalList: data,
      )),
    );
  }
}
