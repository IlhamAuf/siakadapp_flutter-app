import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/fakultas_model.dart';
import '../../domain/repositories/fakultas_repository.dart';

part 'fakultas_event.dart';
part 'fakultas_state.dart';

class FakultasBloc extends Bloc<FakultasEvent, FakultasState> {
  final FakultasRepository repository;

  FakultasBloc({required this.repository}) : super(FakultasInitial()) {
    on<LoadFakultasList>(_onLoadFakultasList);
    on<CreateFakultas>(_onCreateFakultas);
    on<UpdateFakultas>(_onUpdateFakultas);
    on<DeleteFakultas>(_onDeleteFakultas);
  }

  Future<void> _onLoadFakultasList(
    LoadFakultasList event,
    Emitter<FakultasState> emit,
  ) async {
    emit(FakultasLoading());

    final result = await repository.getAllFakultas();

    result.fold(
      (failure) => emit(FakultasError(_mapFailureToMessage(failure))),
      (fakultasList) => emit(FakultasLoaded(fakultasList)),
    );
  }

  Future<void> _onCreateFakultas(
    CreateFakultas event,
    Emitter<FakultasState> emit,
  ) async {
    emit(FakultasLoading());

    final result = await repository.createFakultas(
      kodeFakultas: event.kodeFakultas,
      namaFakultas: event.namaFakultas,
    );

    result.fold(
      (failure) => emit(FakultasError(_mapFailureToMessage(failure))),
      (fakultas) {
        emit(FakultasOperationSuccess('Fakultas berhasil ditambahkan'));
        add(LoadFakultasList());
      },
    );
  }

  Future<void> _onUpdateFakultas(
    UpdateFakultas event,
    Emitter<FakultasState> emit,
  ) async {
    emit(FakultasLoading());

    final result = await repository.updateFakultas(
      id: event.id,
      kodeFakultas: event.kodeFakultas,
      namaFakultas: event.namaFakultas,
    );

    result.fold(
      (failure) => emit(FakultasError(_mapFailureToMessage(failure))),
      (fakultas) {
        emit(FakultasOperationSuccess('Fakultas berhasil diperbarui'));
        add(LoadFakultasList());
      },
    );
  }

  Future<void> _onDeleteFakultas(
    DeleteFakultas event,
    Emitter<FakultasState> emit,
  ) async {
    emit(FakultasLoading());

    final result = await repository.deleteFakultas(event.id);

    result.fold(
      (failure) => emit(FakultasError(_mapFailureToMessage(failure))),
      (_) {
        emit(FakultasOperationSuccess('Fakultas berhasil dihapus'));
        add(LoadFakultasList());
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
