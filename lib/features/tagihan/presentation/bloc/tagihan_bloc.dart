import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/repositories/tagihan_repository.dart';
import 'tagihan_event.dart';
import 'tagihan_state.dart';

@injectable
class TagihanBloc extends Bloc<TagihanEvent, TagihanState> {
  final TagihanRepository repository;

  TagihanBloc(this.repository) : super(const TagihanState()) {
    on<LoadTagihan>(_onLoadTagihan);
    on<LoadPembayaranHistory>(_onLoadPembayaranHistory);
    
    // Admin
    on<LoadAllTagihan>(_onLoadAllTagihan);
    on<CreateTagihan>(_onCreateTagihan);
    on<UpdateTagihan>(_onUpdateTagihan);
    on<DeleteTagihan>(_onDeleteTagihan);
    
    on<LoadAllPembayaran>(_onLoadAllPembayaran);
    on<VerifyPembayaran>(_onVerifyPembayaran);
  }

  Future<void> _onLoadTagihan(LoadTagihan event, Emitter<TagihanState> emit) async {
    emit(state.copyWith(status: TagihanStatus.loading));

    final result = await repository.getTagihan();

    result.fold(
      (failure) => emit(state.copyWith(
        status: TagihanStatus.failure,
        message: failure.message,
      )),
      (tagihanList) => emit(state.copyWith(
        status: TagihanStatus.success,
        tagihanList: tagihanList,
      )),
    );
  }

  Future<void> _onLoadPembayaranHistory(LoadPembayaranHistory event, Emitter<TagihanState> emit) async {
    // We don't change status to loading here to avoid full page reload if user switches tabs
    // Or we can create separate statuses for history vs tagihan loading
    
    final result = await repository.getPembayaranHistory();

    result.fold(
      (failure) => emit(state.copyWith(
        message: failure.message,
      )),
      (historyList) => emit(state.copyWith(
        historyList: historyList,
      )),
    );
  }

  // Admin Handlers
  Future<void> _onLoadAllTagihan(LoadAllTagihan event, Emitter<TagihanState> emit) async {
    emit(state.copyWith(status: TagihanStatus.loading));

    final result = await repository.getAllTagihan();

    result.fold(
      (failure) => emit(state.copyWith(
        status: TagihanStatus.failure,
        message: failure.message,
      )),
      (tagihanList) => emit(state.copyWith(
        status: TagihanStatus.success,
        tagihanList: tagihanList,
      )),
    );
  }

  Future<void> _onCreateTagihan(CreateTagihan event, Emitter<TagihanState> emit) async {
    emit(state.copyWith(status: TagihanStatus.loading));

    final result = await repository.createTagihan(event.tagihan);

    result.fold(
      (failure) => emit(state.copyWith(
        status: TagihanStatus.failure,
        message: failure.message,
      )),
      (tagihan) {
        emit(state.copyWith(
          status: TagihanStatus.success,
          message: 'Tagihan berhasil dibuat',
        ));
        add(const LoadAllTagihan());
      },
    );
  }

  Future<void> _onUpdateTagihan(UpdateTagihan event, Emitter<TagihanState> emit) async {
    emit(state.copyWith(status: TagihanStatus.loading));

    final result = await repository.updateTagihan(event.tagihan);

    result.fold(
      (failure) => emit(state.copyWith(
        status: TagihanStatus.failure,
        message: failure.message,
      )),
      (tagihan) {
        emit(state.copyWith(
          status: TagihanStatus.success,
          message: 'Tagihan berhasil diperbarui',
        ));
        add(const LoadAllTagihan());
      },
    );
  }

  Future<void> _onDeleteTagihan(DeleteTagihan event, Emitter<TagihanState> emit) async {
    emit(state.copyWith(status: TagihanStatus.loading));

    final result = await repository.deleteTagihan(event.id);

    result.fold(
      (failure) => emit(state.copyWith(
        status: TagihanStatus.failure,
        message: failure.message,
      )),
      (_) {
        emit(state.copyWith(
          status: TagihanStatus.success,
          message: 'Tagihan berhasil dihapus',
        ));
        add(const LoadAllTagihan());
      },
    );
  }

  Future<void> _onLoadAllPembayaran(LoadAllPembayaran event, Emitter<TagihanState> emit) async {
    emit(state.copyWith(status: TagihanStatus.loading));

    final result = await repository.getAllPembayaran();

    result.fold(
      (failure) => emit(state.copyWith(
        status: TagihanStatus.failure,
        message: failure.message,
      )),
      (historyList) => emit(state.copyWith(
        status: TagihanStatus.success,
        historyList: historyList,
      )),
    );
  }

  Future<void> _onVerifyPembayaran(VerifyPembayaran event, Emitter<TagihanState> emit) async {
    emit(state.copyWith(status: TagihanStatus.loading));

    final result = await repository.verifyPembayaran(event.id, event.isApproved);

    result.fold(
      (failure) => emit(state.copyWith(
        status: TagihanStatus.failure,
        message: failure.message,
      )),
      (_) {
        emit(state.copyWith(
          status: TagihanStatus.success,
          message: event.isApproved ? 'Pembayaran disetujui' : 'Pembayaran ditolak',
        ));
        add(const LoadAllPembayaran());
      },
    );
  }
}
