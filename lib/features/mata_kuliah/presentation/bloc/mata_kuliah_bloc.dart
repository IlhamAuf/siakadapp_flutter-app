import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../kurikulum/data/models/kurikulum_model.dart';
import '../../../kurikulum/domain/repositories/kurikulum_repository.dart';
import '../../data/models/mata_kuliah_model.dart';
import '../../domain/repositories/mata_kuliah_repository.dart';

import 'package:injectable/injectable.dart';

part 'mata_kuliah_event.dart';
part 'mata_kuliah_state.dart';

@injectable
class MataKuliahBloc extends Bloc<MataKuliahEvent, MataKuliahState> {
  final MataKuliahRepository repository;
  final KurikulumRepository kurikulumRepository;

  MataKuliahBloc({
    required this.repository,
    required this.kurikulumRepository,
  }) : super(const MataKuliahState()) {
    on<LoadMataKuliahList>(_onLoadMataKuliahList);
    on<LoadKurikulumOptions>(_onLoadKurikulumOptions);
    on<CreateMataKuliah>(_onCreateMataKuliah);
    on<UpdateMataKuliah>(_onUpdateMataKuliah);
    on<DeleteMataKuliah>(_onDeleteMataKuliah);
  }

  Future<void> _onLoadMataKuliahList(
    LoadMataKuliahList event,
    Emitter<MataKuliahState> emit,
  ) async {
    emit(state.copyWith(status: MataKuliahStatus.loading));

    final result = await repository.getAllMataKuliah(query: event.query);

    result.fold(
      (failure) => emit(state.copyWith(
        status: MataKuliahStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (mataKuliahList) => emit(state.copyWith(
        status: MataKuliahStatus.success,
        mataKuliahList: mataKuliahList,
      )),
    );
  }

  Future<void> _onLoadKurikulumOptions(
    LoadKurikulumOptions event,
    Emitter<MataKuliahState> emit,
  ) async {
    emit(state.copyWith(status: MataKuliahStatus.loading));

    final result = await kurikulumRepository.getAllKurikulum();

    result.fold(
      (failure) => emit(state.copyWith(
        status: MataKuliahStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (kurikulumList) => emit(state.copyWith(
        status: MataKuliahStatus.success,
        kurikulumList: kurikulumList,
      )),
    );
  }

  Future<void> _onCreateMataKuliah(
    CreateMataKuliah event,
    Emitter<MataKuliahState> emit,
  ) async {
    emit(state.copyWith(status: MataKuliahStatus.loading));

    final result = await repository.createMataKuliah(
      kurikulumId: event.kurikulumId,
      kodeMk: event.kodeMk,
      namaMk: event.namaMk,
      sks: event.sks,
      semesterWajib: event.semesterWajib,
      tipeMk: event.tipeMk,
      deskripsi: event.deskripsi,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: MataKuliahStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (mataKuliah) {
        emit(state.copyWith(
          status: MataKuliahStatus.success,
          message: 'Mata Kuliah berhasil ditambahkan',
        ));
        add(LoadMataKuliahList());
      },
    );
  }

  Future<void> _onUpdateMataKuliah(
    UpdateMataKuliah event,
    Emitter<MataKuliahState> emit,
  ) async {
    emit(state.copyWith(status: MataKuliahStatus.loading));

    final result = await repository.updateMataKuliah(
      id: event.id,
      kurikulumId: event.kurikulumId,
      kodeMk: event.kodeMk,
      namaMk: event.namaMk,
      sks: event.sks,
      semesterWajib: event.semesterWajib,
      tipeMk: event.tipeMk,
      deskripsi: event.deskripsi,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: MataKuliahStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (mataKuliah) {
        emit(state.copyWith(
          status: MataKuliahStatus.success,
          message: 'Mata Kuliah berhasil diperbarui',
        ));
        add(LoadMataKuliahList());
      },
    );
  }

  Future<void> _onDeleteMataKuliah(
    DeleteMataKuliah event,
    Emitter<MataKuliahState> emit,
  ) async {
    emit(state.copyWith(status: MataKuliahStatus.loading));

    final result = await repository.deleteMataKuliah(event.id);

    result.fold(
      (failure) => emit(state.copyWith(
        status: MataKuliahStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (_) {
        emit(state.copyWith(
          status: MataKuliahStatus.success,
          message: 'Mata Kuliah berhasil dihapus',
        ));
        add(LoadMataKuliahList());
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
