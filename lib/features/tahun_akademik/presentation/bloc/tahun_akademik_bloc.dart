import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/tahun_akademik_model.dart';
import '../../domain/repositories/tahun_akademik_repository.dart';

import 'package:injectable/injectable.dart';

part 'tahun_akademik_event.dart';
part 'tahun_akademik_state.dart';

@injectable
class TahunAkademikBloc extends Bloc<TahunAkademikEvent, TahunAkademikState> {
  final TahunAkademikRepository repository;

  TahunAkademikBloc({required this.repository})
      : super(TahunAkademikInitial()) {
    on<LoadTahunAkademikList>(_onLoadTahunAkademikList);
    on<GetActiveTahunAkademik>(_onGetActiveTahunAkademik);
    on<CreateTahunAkademik>(_onCreateTahunAkademik);
    on<UpdateTahunAkademik>(_onUpdateTahunAkademik);
    on<DeleteTahunAkademik>(_onDeleteTahunAkademik);
  }

  Future<void> _onLoadTahunAkademikList(
    LoadTahunAkademikList event,
    Emitter<TahunAkademikState> emit,
  ) async {
    emit(TahunAkademikLoading());

    final result = await repository.getAllTahunAkademik();

    result.fold(
      (failure) => emit(TahunAkademikError(_mapFailureToMessage(failure))),
      (tahunAkademikList) => emit(TahunAkademikLoaded(tahunAkademikList)),
    );
  }

  Future<void> _onGetActiveTahunAkademik(
    GetActiveTahunAkademik event,
    Emitter<TahunAkademikState> emit,
  ) async {
    emit(TahunAkademikLoading());

    final result = await repository.getActiveTahunAkademik();

    result.fold(
      (failure) => emit(TahunAkademikError(_mapFailureToMessage(failure))),
      (tahunAkademik) => emit(ActiveTahunAkademikLoaded(tahunAkademik)),
    );
  }

  Future<void> _onCreateTahunAkademik(
    CreateTahunAkademik event,
    Emitter<TahunAkademikState> emit,
  ) async {
    emit(TahunAkademikLoading());

    final result = await repository.createTahunAkademik(
      kodeTahun: event.kodeTahun,
      namaTahun: event.namaTahun,
      semester: event.semester,
      isKrsOpen: event.isKrsOpen,
      isPenilaianOpen: event.isPenilaianOpen,
    );

    result.fold(
      (failure) => emit(TahunAkademikError(_mapFailureToMessage(failure))),
      (tahunAkademik) {
        emit(TahunAkademikOperationSuccess(
          'TahunAkademik berhasil ditambahkan',
        ));
        add(LoadTahunAkademikList());
      },
    );
  }

  Future<void> _onUpdateTahunAkademik(
    UpdateTahunAkademik event,
    Emitter<TahunAkademikState> emit,
  ) async {
    emit(TahunAkademikLoading());

    final result = await repository.updateTahunAkademik(
      id: event.id,
      kodeTahun: event.kodeTahun,
      namaTahun: event.namaTahun,
      semester: event.semester,
      isKrsOpen: event.isKrsOpen,
      isPenilaianOpen: event.isPenilaianOpen,
    );

    result.fold(
      (failure) => emit(TahunAkademikError(_mapFailureToMessage(failure))),
      (tahunAkademik) {
        emit(TahunAkademikOperationSuccess(
          'Tahun Akademik berhasil diperbarui',
        ));
        add(LoadTahunAkademikList());
      },
    );
  }

  Future<void> _onDeleteTahunAkademik(
    DeleteTahunAkademik event,
    Emitter<TahunAkademikState> emit,
  ) async {
    emit(TahunAkademikLoading());

    final result = await repository.deleteTahunAkademik(event.id);

    result.fold(
      (failure) => emit(TahunAkademikError(_mapFailureToMessage(failure))),
      (_) {
        emit(TahunAkademikOperationSuccess('Tahun Akademik berhasil dihapus'));
        add(LoadTahunAkademikList());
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
