import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../program_studi/data/models/program_studi_model.dart';
import '../../../program_studi/domain/repositories/program_studi_repository.dart';
import '../../data/models/kurikulum_model.dart';
import '../../domain/repositories/kurikulum_repository.dart';

part 'kurikulum_event.dart';
part 'kurikulum_state.dart';

class KurikulumBloc extends Bloc<KurikulumEvent, KurikulumState> {
  final KurikulumRepository repository;
  final ProgramStudiRepository prodiRepository;

  KurikulumBloc({
    required this.repository,
    required this.prodiRepository,
  }) : super(const KurikulumState()) {
    on<LoadKurikulumList>(_onLoadKurikulumList);
    on<LoadProdiList>(_onLoadProdiList);
    on<CreateKurikulum>(_onCreateKurikulum);
    on<UpdateKurikulum>(_onUpdateKurikulum);
    on<DeleteKurikulum>(_onDeleteKurikulum);
  }

  Future<void> _onLoadKurikulumList(
    LoadKurikulumList event,
    Emitter<KurikulumState> emit,
  ) async {
    emit(state.copyWith(status: KurikulumStatus.loading));

    final result = await repository.getAllKurikulum();

    result.fold(
      (failure) => emit(state.copyWith(
        status: KurikulumStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (kurikulumList) => emit(state.copyWith(
        status: KurikulumStatus.success,
        kurikulumList: kurikulumList,
      )),
    );
  }

  Future<void> _onLoadProdiList(
    LoadProdiList event,
    Emitter<KurikulumState> emit,
  ) async {
    emit(state.copyWith(status: KurikulumStatus.loading));

    final result = await prodiRepository.getAllProgramStudi();

    result.fold(
      (failure) => emit(state.copyWith(
        status: KurikulumStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (prodiList) => emit(state.copyWith(
        status: KurikulumStatus.success,
        prodiList: prodiList,
      )),
    );
  }

  Future<void> _onCreateKurikulum(
    CreateKurikulum event,
    Emitter<KurikulumState> emit,
  ) async {
    emit(state.copyWith(status: KurikulumStatus.loading));

    final result = await repository.createKurikulum(
      prodiId: event.prodiId,
      kodeKurikulum: event.kodeKurikulum,
      namaKurikulum: event.namaKurikulum,
      tahunMulai: event.tahunMulai,
      statusKurikulum: event.statusKurikulum,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: KurikulumStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (kurikulum) {
        emit(state.copyWith(
          status: KurikulumStatus.success,
          message: 'Kurikulum berhasil ditambahkan',
        ));
        add(LoadKurikulumList());
      },
    );
  }

  Future<void> _onUpdateKurikulum(
    UpdateKurikulum event,
    Emitter<KurikulumState> emit,
  ) async {
    emit(state.copyWith(status: KurikulumStatus.loading));

    final result = await repository.updateKurikulum(
      id: event.id,
      prodiId: event.prodiId,
      kodeKurikulum: event.kodeKurikulum,
      namaKurikulum: event.namaKurikulum,
      tahunMulai: event.tahunMulai,
      statusKurikulum: event.statusKurikulum,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: KurikulumStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (kurikulum) {
        emit(state.copyWith(
          status: KurikulumStatus.success,
          message: 'Kurikulum berhasil diperbarui',
        ));
        add(LoadKurikulumList());
      },
    );
  }

  Future<void> _onDeleteKurikulum(
    DeleteKurikulum event,
    Emitter<KurikulumState> emit,
  ) async {
    emit(state.copyWith(status: KurikulumStatus.loading));

    final result = await repository.deleteKurikulum(event.id);

    result.fold(
      (failure) => emit(state.copyWith(
        status: KurikulumStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (_) {
        emit(state.copyWith(
          status: KurikulumStatus.success,
          message: 'Kurikulum berhasil dihapus',
        ));
        add(LoadKurikulumList());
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
