import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../dosen/data/models/dosen_model.dart';
import '../../../dosen/domain/repositories/dosen_repository.dart';
import '../../../program_studi/data/models/program_studi_model.dart';
import '../../../program_studi/domain/repositories/program_studi_repository.dart';
import '../../data/models/mahasiswa_model.dart';
import '../../domain/repositories/mahasiswa_repository.dart';

part 'mahasiswa_event.dart';
part 'mahasiswa_state.dart';

class MahasiswaBloc extends Bloc<MahasiswaEvent, MahasiswaState> {
  final MahasiswaRepository repository;
  final ProgramStudiRepository prodiRepository;
  final DosenRepository dosenRepository;

  MahasiswaBloc({
    required this.repository,
    required this.prodiRepository,
    required this.dosenRepository,
  }) : super(MahasiswaInitial()) {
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
    emit(MahasiswaLoading());

    final result = await repository.getAllMahasiswa();

    result.fold(
      (failure) => emit(MahasiswaError(_mapFailureToMessage(failure))),
      (mahasiswaList) => emit(MahasiswaLoaded(mahasiswaList)),
    );
  }

  Future<void> _onLoadFormData(
    LoadFormData event,
    Emitter<MahasiswaState> emit,
  ) async {
    final prodiResult = await prodiRepository.getAllProgramStudi();
    final dosenResult = await dosenRepository.getAllDosen();

    prodiResult.fold(
      (failure) => null,
      (prodiList) {
        dosenResult.fold(
          (failure) => null,
          (dosenList) {
            emit(MahasiswaFormReady(
              prodiList: prodiList,
              dosenList: dosenList,
            ));
          },
        );
      },
    );
  }

  Future<void> _onCreateMahasiswa(
    CreateMahasiswa event,
    Emitter<MahasiswaState> emit,
  ) async {
    emit(MahasiswaLoading());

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
      (failure) => emit(MahasiswaError(_mapFailureToMessage(failure))),
      (mahasiswa) {
        emit(MahasiswaOperationSuccess('Mahasiswa berhasil ditambahkan'));
        add(LoadMahasiswaList());
      },
    );
  }

  Future<void> _onUpdateMahasiswa(
    UpdateMahasiswa event,
    Emitter<MahasiswaState> emit,
  ) async {
    emit(MahasiswaLoading());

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
      (failure) => emit(MahasiswaError(_mapFailureToMessage(failure))),
      (mahasiswa) {
        emit(MahasiswaOperationSuccess('Mahasiswa berhasil diperbarui'));
        add(LoadMahasiswaList());
      },
    );
  }

  Future<void> _onDeleteMahasiswa(
    DeleteMahasiswa event,
    Emitter<MahasiswaState> emit,
  ) async {
    emit(MahasiswaLoading());

    final result = await repository.deleteMahasiswa(event.id);

    result.fold(
      (failure) => emit(MahasiswaError(_mapFailureToMessage(failure))),
      (_) {
        emit(MahasiswaOperationSuccess('Mahasiswa berhasil dihapus'));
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
