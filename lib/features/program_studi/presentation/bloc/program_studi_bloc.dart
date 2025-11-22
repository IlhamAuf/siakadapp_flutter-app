import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../fakultas/data/models/fakultas_model.dart';
import '../../../fakultas/domain/repositories/fakultas_repository.dart';
import '../../data/models/program_studi_model.dart';
import '../../domain/repositories/program_studi_repository.dart';

part 'program_studi_event.dart';
part 'program_studi_state.dart';

class ProgramStudiBloc extends Bloc<ProgramStudiEvent, ProgramStudiState> {
  final ProgramStudiRepository repository;
  final FakultasRepository fakultasRepository;

  ProgramStudiBloc({
    required this.repository,
    required this.fakultasRepository,
  }) : super(const ProgramStudiState()) {
    on<LoadProgramStudiList>(_onLoadProgramStudiList);
    on<LoadFakultasOptions>(_onLoadFakultasOptions);
    on<CreateProgramStudi>(_onCreateProgramStudi);
    on<UpdateProgramStudi>(_onUpdateProgramStudi);
    on<DeleteProgramStudi>(_onDeleteProgramStudi);
  }

  Future<void> _onLoadProgramStudiList(
    LoadProgramStudiList event,
    Emitter<ProgramStudiState> emit,
  ) async {
    emit(state.copyWith(status: ProgramStudiStatus.loading));

    final result = await repository.getAllProgramStudi();

    result.fold(
      (failure) => emit(state.copyWith(
        status: ProgramStudiStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (prodiList) => emit(state.copyWith(
        status: ProgramStudiStatus.success,
        prodiList: prodiList,
      )),
    );
  }

  Future<void> _onLoadFakultasOptions(
    LoadFakultasOptions event,
    Emitter<ProgramStudiState> emit,
  ) async {
    emit(state.copyWith(status: ProgramStudiStatus.loading));

    final result = await fakultasRepository.getAllFakultas();

    result.fold(
      (failure) => emit(state.copyWith(
        status: ProgramStudiStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (fakultasList) => emit(state.copyWith(
        status: ProgramStudiStatus.success,
        fakultasList: fakultasList,
      )),
    );
  }

  Future<void> _onCreateProgramStudi(
    CreateProgramStudi event,
    Emitter<ProgramStudiState> emit,
  ) async {
    emit(state.copyWith(status: ProgramStudiStatus.loading));

    final result = await repository.createProgramStudi(
      fakultasId: event.fakultasId,
      kodeProdi: event.kodeProdi,
      namaProdi: event.namaProdi,
      jenjang: event.jenjang,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: ProgramStudiStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (prodi) {
        emit(state.copyWith(
          status: ProgramStudiStatus.success,
          message: 'Program Studi berhasil ditambahkan',
        ));
        add(LoadProgramStudiList());
      },
    );
  }

  Future<void> _onUpdateProgramStudi(
    UpdateProgramStudi event,
    Emitter<ProgramStudiState> emit,
  ) async {
    emit(state.copyWith(status: ProgramStudiStatus.loading));

    final result = await repository.updateProgramStudi(
      id: event.id,
      fakultasId: event.fakultasId,
      kodeProdi: event.kodeProdi,
      namaProdi: event.namaProdi,
      jenjang: event.jenjang,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: ProgramStudiStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (prodi) {
        emit(state.copyWith(
          status: ProgramStudiStatus.success,
          message: 'Program Studi berhasil diperbarui',
        ));
        add(LoadProgramStudiList());
      },
    );
  }

  Future<void> _onDeleteProgramStudi(
    DeleteProgramStudi event,
    Emitter<ProgramStudiState> emit,
  ) async {
    emit(state.copyWith(status: ProgramStudiStatus.loading));

    final result = await repository.deleteProgramStudi(event.id);

    result.fold(
      (failure) => emit(state.copyWith(
        status: ProgramStudiStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (_) {
        emit(state.copyWith(
          status: ProgramStudiStatus.success,
          message: 'Program Studi berhasil dihapus',
        ));
        add(LoadProgramStudiList());
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is NetworkFailure) {
      return failure.message;
    } else if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is ValidationFailure) {
      return failure.message;
    } else if (failure is NotFoundFailure) {
      return failure.message;
    }
    return 'Terjadi kesalahan';
  }
}
