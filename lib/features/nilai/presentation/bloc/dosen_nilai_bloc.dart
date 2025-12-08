import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';
import '../../domain/repositories/nilai_repository.dart';

part 'dosen_nilai_event.dart';
part 'dosen_nilai_state.dart';

@injectable
class DosenNilaiBloc extends Bloc<DosenNilaiEvent, DosenNilaiState> {
  final NilaiRepository _repository;

  DosenNilaiBloc(this._repository) : super(DosenNilaiInitial()) {
    on<LoadNilaiKelas>(_onLoadNilaiKelas);
    on<InputNilai>(_onInputNilai);
    on<UpdateNilai>(_onUpdateNilai);
    on<BulkInputNilai>(_onBulkInputNilai);
  }

  Future<void> _onLoadNilaiKelas(
    LoadNilaiKelas event,
    Emitter<DosenNilaiState> emit,
  ) async {
    emit(DosenNilaiLoading());
    
    final result = await _repository.getNilaiByKelas(event.kelasId);
    
    result.fold(
      (failure) => emit(DosenNilaiError(failure.message)),
      (nilaiList) => emit(DosenNilaiLoaded(nilaiList)),
    );
  }

  Future<void> _onInputNilai(
    InputNilai event,
    Emitter<DosenNilaiState> emit,
  ) async {
    emit(DosenNilaiSubmitting());
    
    final result = await _repository.inputNilai(
      krsId: event.krsId,
      nilaiTugas: event.nilaiTugas,
      nilaiUts: event.nilaiUts,
      nilaiUas: event.nilaiUas,
    );
    
    result.fold(
      (failure) => emit(DosenNilaiError(failure.message)),
      (_) => emit(const DosenNilaiSuccess('Nilai berhasil diinput')),
    );
  }

  Future<void> _onUpdateNilai(
    UpdateNilai event,
    Emitter<DosenNilaiState> emit,
  ) async {
    emit(DosenNilaiSubmitting());
    
    final result = await _repository.updateNilai(
      krsId: event.krsId,
      nilaiTugas: event.nilaiTugas,
      nilaiUts: event.nilaiUts,
      nilaiUas: event.nilaiUas,
    );
    
    result.fold(
      (failure) => emit(DosenNilaiError(failure.message)),
      (_) => emit(const DosenNilaiSuccess('Nilai berhasil diupdate')),
    );
  }

  Future<void> _onBulkInputNilai(
    BulkInputNilai event,
    Emitter<DosenNilaiState> emit,
  ) async {
    emit(DosenNilaiSubmitting());
    
    final result = await _repository.bulkInputNilai(nilaiList: event.nilaiList);
    
    result.fold(
      (failure) => emit(DosenNilaiError(failure.message)),
      (bulkResult) => emit(DosenNilaiBulkSuccess(
        'Berhasil input ${bulkResult.successCount} nilai, gagal ${bulkResult.failedCount}',
        bulkResult.successCount,
        bulkResult.failedCount,
      )),
    );
  }
}
