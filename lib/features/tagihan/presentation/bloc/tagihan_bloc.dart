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
}
