import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/kelas.dart';
import '../../domain/usecases/create_kelas.dart';
import '../../domain/usecases/delete_kelas.dart';
import '../../domain/usecases/get_kelas.dart';
import '../../domain/usecases/update_kelas.dart';

import 'kelas_event.dart';
import 'kelas_state.dart';

@injectable
class KelasBloc extends Bloc<KelasEvent, KelasState> {
  final GetKelas getKelas;
  final CreateKelas createKelas;
  final UpdateKelas updateKelas;
  final DeleteKelas deleteKelas;

  KelasBloc({
    required this.getKelas,
    required this.createKelas,
    required this.updateKelas,
    required this.deleteKelas,
  }) : super(KelasInitial()) {
    on<GetKelasEvent>(_onGetKelas);
    on<CreateKelasEvent>(_onCreateKelas);
    on<UpdateKelasEvent>(_onUpdateKelas);
    on<DeleteKelasEvent>(_onDeleteKelas);
  }

  Future<void> _onGetKelas(GetKelasEvent event, Emitter<KelasState> emit) async {
    emit(KelasLoading());
    final result = await getKelas(NoParams());
    result.fold(
      (failure) => emit(KelasError(failure.message)),
      (data) => emit(KelasLoaded(data)),
    );
  }

  Future<void> _onCreateKelas(CreateKelasEvent event, Emitter<KelasState> emit) async {
    emit(KelasLoading());
    final result = await createKelas(event.kelas);
    result.fold(
      (failure) => emit(KelasError(failure.message)),
      (data) {
        emit(const KelasOperationSuccess('Kelas berhasil dibuat'));
        add(GetKelasEvent());
      },
    );
  }

  Future<void> _onUpdateKelas(UpdateKelasEvent event, Emitter<KelasState> emit) async {
    emit(KelasLoading());
    final result = await updateKelas(event.kelas);
    result.fold(
      (failure) => emit(KelasError(failure.message)),
      (data) {
        emit(const KelasOperationSuccess('Kelas berhasil diupdate'));
        add(GetKelasEvent());
      },
    );
  }

  Future<void> _onDeleteKelas(DeleteKelasEvent event, Emitter<KelasState> emit) async {
    emit(KelasLoading());
    final result = await deleteKelas(event.id);
    result.fold(
      (failure) => emit(KelasError(failure.message)),
      (data) {
        emit(const KelasOperationSuccess('Kelas berhasil dihapus'));
        add(GetKelasEvent());
      },
    );
  }
}
