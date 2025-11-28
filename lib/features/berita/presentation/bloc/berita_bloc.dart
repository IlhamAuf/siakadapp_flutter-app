import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/berita.dart';
import '../../domain/repositories/berita_repository.dart';

part 'berita_event.dart';
part 'berita_state.dart';

@injectable
class BeritaBloc extends Bloc<BeritaEvent, BeritaState> {
  final BeritaRepository repository;

  BeritaBloc({required this.repository}) : super(const BeritaState()) {
    on<LoadBeritaList>(_onLoadBeritaList);
  }

  Future<void> _onLoadBeritaList(
    LoadBeritaList event,
    Emitter<BeritaState> emit,
  ) async {
    emit(state.copyWith(status: BeritaStatus.loading));

    final result = await repository.getAllBerita(event.query);

    result.fold(
      (failure) => emit(state.copyWith(
        status: BeritaStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (beritaList) => emit(state.copyWith(
        status: BeritaStatus.success,
        beritaList: beritaList,
      )),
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
