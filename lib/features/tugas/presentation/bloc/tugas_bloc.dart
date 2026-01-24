import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/tugas.dart';
import '../../../krs/domain/entities/krs.dart';
import '../../domain/repositories/tugas_repository.dart';

part 'tugas_event.dart';
part 'tugas_state.dart';

@injectable
class TugasBloc extends Bloc<TugasEvent, TugasState> {
  final TugasRepository repository;

  TugasBloc(this.repository) : super(const TugasState()) {
    on<LoadStudentTugas>(_onLoadStudentTugas);
    on<LoadStudentClasses>(_onLoadStudentClasses);
    on<LoadTugasForClass>(_onLoadTugasForClass);
    on<RefreshTugas>(_onRefreshTugas);
    on<SubmitTugas>(_onSubmitTugas);
  }

  Future<void> _onLoadStudentClasses(
    LoadStudentClasses event,
    Emitter<TugasState> emit,
  ) async {
    emit(state.copyWith(status: TugasStatus.loading));

    final result = await repository.getStudentClasses();

    result.fold(
      (failure) => emit(state.copyWith(
        status: TugasStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (krsList) => emit(state.copyWith(
        status: TugasStatus.success,
        krsList: krsList,
      )),
    );
  }

  Future<void> _onLoadTugasForClass(
    LoadTugasForClass event,
    Emitter<TugasState> emit,
  ) async {
    final newClassStatus = Map<int, TugasStatus>.from(state.classStatus);
    newClassStatus[event.kelasId] = TugasStatus.loading;
    emit(state.copyWith(classStatus: newClassStatus));

    final result = await repository.getTugasByKelas(event.kelasId);

    result.fold(
      (failure) {
        final updatedStatus = Map<int, TugasStatus>.from(state.classStatus);
        updatedStatus[event.kelasId] = TugasStatus.failure;
        emit(state.copyWith(classStatus: updatedStatus));
      },
      (tugasList) {
        final updatedTugasByKelas = Map<int, List<Tugas>>.from(state.tugasByKelas);
        updatedTugasByKelas[event.kelasId] = tugasList;

        final updatedStatus = Map<int, TugasStatus>.from(state.classStatus);
        updatedStatus[event.kelasId] = TugasStatus.success;

        // Update global counts if needed, or just keep them per class
        emit(state.copyWith(
          tugasByKelas: updatedTugasByKelas,
          classStatus: updatedStatus,
        ));
      },
    );
  }

  Future<void> _onLoadStudentTugas(
    LoadStudentTugas event,
    Emitter<TugasState> emit,
  ) async {
    emit(state.copyWith(status: TugasStatus.loading));

    // 1. Get classes first
    final classesResult = await repository.getStudentClasses();
    
    await classesResult.fold(
      (failure) async => emit(state.copyWith(
        status: TugasStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (krsList) async {
        emit(state.copyWith(
          status: TugasStatus.success,
          krsList: krsList,
        ));

        if (krsList.isEmpty) return;

        // 2. Fetch tasks for each class and update counts incrementally
        int total = 0;
        int pending = 0;
        int completed = 0;
        final Map<int, List<Tugas>> tugasByKelas = {};
        final Map<int, TugasStatus> classStatus = {};

        for (final krs in krsList) {
          classStatus[krs.kelasId] = TugasStatus.loading;
        }
        emit(state.copyWith(classStatus: classStatus));

        // We can still use Future.wait but maybe with a limit if needed.
        // For now, let's just fetch them and update state.
        final List<Future<void>> futures = [];
        for (final krs in krsList) {
          futures.add(repository.getTugasByKelas(krs.kelasId).then((result) {
            result.fold(
              (failure) {
                classStatus[krs.kelasId] = TugasStatus.failure;
              },
              (tugasList) {
                tugasByKelas[krs.kelasId] = tugasList;
                classStatus[krs.kelasId] = TugasStatus.success;
                
                total += tugasList.length;
                pending += tugasList.where((t) => t.fileTugas == null || t.fileTugas!.isEmpty).length;
                completed += tugasList.where((t) => t.fileTugas != null && t.fileTugas!.isNotEmpty).length;
              },
            );
            // Emit update after each class is fetched
            emit(state.copyWith(
              tugasByKelas: Map<int, List<Tugas>>.from(tugasByKelas),
              classStatus: Map<int, TugasStatus>.from(classStatus),
              totalTugas: total,
              pendingTugas: pending,
              completedTugas: completed,
            ));
          }));
        }

        await Future.wait(futures);
      },
    );
  }

  Future<void> _onRefreshTugas(
    RefreshTugas event,
    Emitter<TugasState> emit,
  ) async {
    // Just call the same logic as LoadStudentTugas but without the full page loading state if preferred
    // For simplicity, let's just trigger LoadStudentTugas logic
    await _onLoadStudentTugas(const LoadStudentTugas(), emit);
  }

  Future<void> _onSubmitTugas(
    SubmitTugas event,
    Emitter<TugasState> emit,
  ) async {
    print('BLOC: Starting submission for tugasId: ${event.tugasId}');
    emit(state.copyWith(submissionStatus: TugasStatus.loading));

    final result = await repository.submitTugas(event.tugasId, event.fileTugas, event.catatan);
    print('BLOC: Repository result received');

    result.fold(
      (failure) => emit(state.copyWith(
        submissionStatus: TugasStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (_) {
        print('BLOC: Submission successful');
        emit(state.copyWith(submissionStatus: TugasStatus.success));
        // Refresh the list to update the task status
        add(const LoadStudentTugas());
      },
    );
  }

  String _mapFailureToMessage(dynamic failure) {
    return failure.toString();
  }
}
