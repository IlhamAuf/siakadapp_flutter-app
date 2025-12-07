import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/repositories/nilai_repository.dart';
import 'nilai_event.dart';
import 'nilai_state.dart';

@injectable
class NilaiBloc extends Bloc<NilaiEvent, NilaiState> {
  final NilaiRepository repository;

  NilaiBloc(this.repository) : super(const NilaiState()) {
    on<LoadNilai>(_onLoadNilai);
    on<LoadKHS>(_onLoadKHS);
    on<LoadTranskrip>(_onLoadTranskrip);
  }

  Future<void> _onLoadNilai(LoadNilai event, Emitter<NilaiState> emit) async {
    emit(state.copyWith(status: NilaiStatus.loading));

    final result = await repository.getNilai(tahunAkademikId: event.tahunAkademikId);

    result.fold(
      (failure) => emit(state.copyWith(
        status: NilaiStatus.failure,
        message: failure.message,
      )),
      (nilaiList) => emit(state.copyWith(
        status: NilaiStatus.success,
        nilaiList: nilaiList,
      )),
    );
  }

  Future<void> _onLoadKHS(LoadKHS event, Emitter<NilaiState> emit) async {
    emit(state.copyWith(status: NilaiStatus.loading));

    final result = await repository.getKHS(event.tahunAkademikId);

    result.fold(
      (failure) => emit(state.copyWith(
        status: NilaiStatus.failure,
        message: failure.message,
      )),
      (khs) => emit(state.copyWith(
        status: NilaiStatus.success,
        khs: khs,
      )),
    );
  }

  Future<void> _onLoadTranskrip(LoadTranskrip event, Emitter<NilaiState> emit) async {
    emit(state.copyWith(status: NilaiStatus.loading));

    final result = await repository.getTranskrip();

    result.fold(
      (failure) => emit(state.copyWith(
        status: NilaiStatus.failure,
        message: failure.message,
      )),
      (transkrip) => emit(state.copyWith(
        status: NilaiStatus.success,
        transkrip: transkrip,
      )),
    );
  }
}
