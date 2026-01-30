import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';
import '../../domain/repositories/nilai_repository.dart';
import '../../data/models/grading_policy_model.dart';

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
    on<LoadGradingPolicy>(_onLoadGradingPolicy);
    on<UpdateGradingPolicy>(_onUpdateGradingPolicy);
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

  Future<void> _onLoadGradingPolicy(
    LoadGradingPolicy event,
    Emitter<DosenNilaiState> emit,
  ) async {
    // Keep current state to avoid full page reload if possible, 
    // but for now let's just emit loading if it's a separate page/dialog
    // Or we can add a specific state.
    // For simplicity, we might need a new state or extend existing one.
    // Let's modify DosenNilaiState to hold policy data optionally
    
    // Actually simplicity: Just emit loaded with Policy data if we change state structure
    // But since DosenNilaiState hierarchy is simple, let's create a specific one or make it a mixin
    // Ideally we should use a separate Bloc or distinct state. 
    // Let's use a specific state for Policy Loading? 
    // No, better to add `GradingPolicyLoaded` state.
    emit(DosenNilaiLoading());
    final result = await _repository.getGradingPolicy(event.kelasId);
    result.fold(
      (failure) => emit(DosenNilaiError(failure.message)),
      (policy) => emit(GradingPolicyState(policy)),
    );
  }

  Future<void> _onUpdateGradingPolicy(
    UpdateGradingPolicy event,
    Emitter<DosenNilaiState> emit,
  ) async {
    emit(DosenNilaiSubmitting());
    final result = await _repository.updateGradingPolicy(
      kelasId: event.kelasId,
      policy: event.policy,
    );
    result.fold(
      (failure) => emit(DosenNilaiError(failure.message)),
      (policy) => emit(GradingPolicyState(policy, message: 'Pengaturan bobot berhasil disimpan')),
    );
  }
}
