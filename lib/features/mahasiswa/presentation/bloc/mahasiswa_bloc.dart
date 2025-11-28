import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../dosen/data/models/dosen_model.dart';
import '../../../dosen/domain/repositories/dosen_repository.dart';
import '../../../program_studi/data/models/program_studi_model.dart';
import '../../../program_studi/domain/repositories/program_studi_repository.dart';
import '../../data/models/mahasiswa_model.dart';
import '../../domain/repositories/mahasiswa_repository.dart';

import 'package:injectable/injectable.dart';

part 'mahasiswa_event.dart';
part 'mahasiswa_state.dart';

@injectable
class MahasiswaBloc extends Bloc<MahasiswaEvent, MahasiswaState> {
  final MahasiswaRepository repository;
  final ProgramStudiRepository prodiRepository;
  final DosenRepository dosenRepository;

  MahasiswaBloc({
    required this.repository,
    required this.prodiRepository,
    required this.dosenRepository,
  }) : super(const MahasiswaState()) {
    on<LoadMahasiswaList>(_onLoadMahasiswaList);
    on<LoadFormData>(_onLoadFormData);
    on<CreateMahasiswa>(_onCreateMahasiswa);
    on<UpdateMahasiswa>(_onUpdateMahasiswa);
    on<DeleteMahasiswa>(_onDeleteMahasiswa);
  }

  Future<void> _onLoadMahasiswaList(
    LoadMahasiswaList event,
    Emitter<MahasiswaState> emit,
  ) async {
    if (state.hasReachedMax && event.page != 1 && event.query == null) return;

    if (event.page == 1 || event.query != null) {
      emit(state.copyWith(status: MahasiswaStatus.loading));
    }

    final result = await repository.getAllMahasiswa(
      page: event.page ?? 1,
      perPage: event.perPage ?? 10,
      query: event.query,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: MahasiswaStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (mahasiswaList) {
        final isSearch = event.query != null && event.query!.isNotEmpty;
        final isFirstPage = event.page == 1 || event.page == null;
        
        // Assuming backend returns empty list when no more data
        final hasReachedMax = mahasiswaList.isEmpty; 
        
        List<MahasiswaModel> updatedList;
        if (isFirstPage || isSearch) {
          updatedList = mahasiswaList;
        } else {
          updatedList = List.of(state.mahasiswaList)..addAll(mahasiswaList);
        }

        emit(state.copyWith(
          status: MahasiswaStatus.success,
          mahasiswaList: updatedList,
          hasReachedMax: hasReachedMax,
          currentPage: event.page ?? 1,
        ));
      },
    );
  }

  Future<void> _onLoadFormData(
    LoadFormData event,
    Emitter<MahasiswaState> emit,
  ) async {
    emit(state.copyWith(status: MahasiswaStatus.loading));

    final prodiResult = await prodiRepository.getAllProgramStudi();
    final dosenResult = await dosenRepository.getAllDosen();

    List<ProgramStudiModel> prodiList = state.prodiList;
    List<DosenModel> dosenList = state.dosenList;
    String? errorMessage;

    prodiResult.fold(
      (failure) => errorMessage = _mapFailureToMessage(failure),
      (list) => prodiList = list,
    );

    dosenResult.fold(
      (failure) => errorMessage = _mapFailureToMessage(failure),
      (list) => dosenList = list,
    );

    if (errorMessage != null) {
      emit(state.copyWith(
        status: MahasiswaStatus.failure,
        message: errorMessage,
      ));
    } else {
      emit(state.copyWith(
        status: MahasiswaStatus.success,
        prodiList: prodiList,
        dosenList: dosenList,
      ));
    }
  }

  Future<void> _onCreateMahasiswa(
    CreateMahasiswa event,
    Emitter<MahasiswaState> emit,
  ) async {
    emit(state.copyWith(status: MahasiswaStatus.loading));

    final result = await repository.createMahasiswa(
      prodiId: event.prodiId,
      dosenPaId: event.dosenPaId,
      nim: event.nim,
      namaMahasiswa: event.namaMahasiswa,
      angkatan: event.angkatan,
      email: event.email,
      noTelp: event.noTelp,
      alamat: event.alamat,
      statusMahasiswa: event.statusMahasiswa,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: MahasiswaStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (mahasiswa) {
        emit(state.copyWith(
          status: MahasiswaStatus.success,
          message: 'Mahasiswa berhasil ditambahkan',
        ));
        add(LoadMahasiswaList());
      },
    );
  }

  Future<void> _onUpdateMahasiswa(
    UpdateMahasiswa event,
    Emitter<MahasiswaState> emit,
  ) async {
    emit(state.copyWith(status: MahasiswaStatus.loading));

    final result = await repository.updateMahasiswa(
      id: event.id,
      prodiId: event.prodiId,
      dosenPaId: event.dosenPaId,
      nim: event.nim,
      namaMahasiswa: event.namaMahasiswa,
      angkatan: event.angkatan,
      email: event.email,
      noTelp: event.noTelp,
      alamat: event.alamat,
      statusMahasiswa: event.statusMahasiswa,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: MahasiswaStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (mahasiswa) {
        emit(state.copyWith(
          status: MahasiswaStatus.success,
          message: 'Mahasiswa berhasil diperbarui',
        ));
        add(LoadMahasiswaList());
      },
    );
  }

  Future<void> _onDeleteMahasiswa(
    DeleteMahasiswa event,
    Emitter<MahasiswaState> emit,
  ) async {
    emit(state.copyWith(status: MahasiswaStatus.loading));

    final result = await repository.deleteMahasiswa(event.id);

    result.fold(
      (failure) => emit(state.copyWith(
        status: MahasiswaStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (_) {
        emit(state.copyWith(
          status: MahasiswaStatus.success,
          message: 'Mahasiswa berhasil dihapus',
        ));
        add(LoadMahasiswaList());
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
