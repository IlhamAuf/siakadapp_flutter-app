import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../program_studi/data/models/program_studi_model.dart';
import '../../../program_studi/domain/repositories/program_studi_repository.dart';
import '../../data/models/dosen_model.dart';
import '../../domain/repositories/dosen_repository.dart';

part 'dosen_event.dart';
part 'dosen_state.dart';

class DosenBloc extends Bloc<DosenEvent, DosenState> {
  final DosenRepository repository;
  final ProgramStudiRepository prodiRepository;

  DosenBloc({
    required this.repository,
    required this.prodiRepository,
  }) : super(DosenInitial()) {
    on<LoadDosenList>(_onLoadDosenList);
    on<LoadProdiList>(_onLoadProdiList);
    on<CreateDosen>(_onCreateDosen);
    on<UpdateDosen>(_onUpdateDosen);
    on<DeleteDosen>(_onDeleteDosen);
  }

  Future<void> _onLoadDosenList(
    LoadDosenList event,
    Emitter<DosenState> emit,
  ) async {
    emit(DosenLoading());

    final result = await repository.getAllDosen();

    result.fold(
      (failure) => emit(DosenError(_mapFailureToMessage(failure))),
      (dosenList) => emit(DosenLoaded(dosenList)),
    );
  }

  Future<void> _onLoadProdiList(
    LoadProdiList event,
    Emitter<DosenState> emit,
  ) async {
    final result = await prodiRepository.getAllProgramStudi();

    result.fold(
      (failure) => null,
      (prodiList) {
        if (state is DosenFormReady) {
          emit((state as DosenFormReady).copyWith(prodiList: prodiList));
        } else {
          emit(DosenFormReady(prodiList: prodiList));
        }
      },
    );
  }

  Future<void> _onCreateDosen(
    CreateDosen event,
    Emitter<DosenState> emit,
  ) async {
    emit(DosenLoading());

    final result = await repository.createDosen(
      prodiId: event.prodiId,
      nidn: event.nidn,
      namaDosen: event.namaDosen,
      email: event.email,
      noTelp: event.noTelp,
    );

    result.fold(
      (failure) => emit(DosenError(_mapFailureToMessage(failure))),
      (dosen) {
        emit(DosenOperationSuccess('Dosen berhasil ditambahkan'));
        add(LoadDosenList());
      },
    );
  }

  Future<void> _onUpdateDosen(
    UpdateDosen event,
    Emitter<DosenState> emit,
  ) async {
    emit(DosenLoading());

    final result = await repository.updateDosen(
      id: event.id,
      prodiId: event.prodiId,
      nidn: event.nidn,
      namaDosen: event.namaDosen,
      email: event.email,
      noTelp: event.noTelp,
    );

    result.fold(
      (failure) => emit(DosenError(_mapFailureToMessage(failure))),
      (dosen) {
        emit(DosenOperationSuccess('Dosen berhasil diperbarui'));
        add(LoadDosenList());
      },
    );
  }

  Future<void> _onDeleteDosen(
    DeleteDosen event,
    Emitter<DosenState> emit,
  ) async {
    emit(DosenLoading());

    final result = await repository.deleteDosen(event.id);

    result.fold(
      (failure) => emit(DosenError(_mapFailureToMessage(failure))),
      (_) {
        emit(DosenOperationSuccess('Dosen berhasil dihapus'));
        add(LoadDosenList());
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
