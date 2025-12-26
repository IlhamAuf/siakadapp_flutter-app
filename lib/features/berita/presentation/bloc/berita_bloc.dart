import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/berita.dart';
import '../../domain/repositories/berita_repository.dart';
import '../../domain/usecases/create_berita.dart';
import '../../domain/usecases/update_berita.dart';

part 'berita_event.dart';
part 'berita_state.dart';

@injectable
class BeritaBloc extends Bloc<BeritaEvent, BeritaState> {
  final BeritaRepository repository;
  final CreateBerita createBerita;
  final UpdateBerita updateBerita;

  BeritaBloc({
    required this.repository,
    required this.createBerita,
    required this.updateBerita,
  }) : super(const BeritaState()) {
    on<LoadBeritaList>(_onLoadBeritaList);
    on<LoadMoreBerita>(_onLoadMoreBerita);
    on<CreateBeritaEvent>(_onCreateBerita);
    on<UpdateBeritaEvent>(_onUpdateBerita);
    on<LoadBookmarks>(_onLoadBookmarks);
    on<ToggleBookmark>(_onToggleBookmark);
  }

  Future<void> _onLoadBookmarks(
    LoadBookmarks event,
    Emitter<BeritaState> emit,
  ) async {
    final result = await repository.getBookmarkedIds();
    result.fold(
      (failure) => null, // Ignore failure for bookmarks
      (ids) => emit(state.copyWith(bookmarkedIds: ids)),
    );
  }

  Future<void> _onToggleBookmark(
    ToggleBookmark event,
    Emitter<BeritaState> emit,
  ) async {
    final isBookmarked = state.bookmarkedIds.contains(event.id);
    final result = isBookmarked
        ? await repository.removeBookmark(event.id)
        : await repository.saveBookmark(event.id);

    result.fold(
      (failure) => emit(state.copyWith(message: _mapFailureToMessage(failure))),
      (_) {
        final updatedIds = List<int>.from(state.bookmarkedIds);
        if (isBookmarked) {
          updatedIds.remove(event.id);
        } else {
          updatedIds.add(event.id);
        }
        emit(state.copyWith(
          bookmarkedIds: updatedIds,
          message: isBookmarked ? 'Berita dihapus dari simpanan' : 'Berita berhasil disimpan',
        ));
      },
    );
  }

  Future<void> _onUpdateBerita(
    UpdateBeritaEvent event,
    Emitter<BeritaState> emit,
  ) async {
    emit(state.copyWith(formStatus: BeritaFormStatus.loading));

    final result = await updateBerita(event.berita);

    result.fold(
      (failure) => emit(state.copyWith(
        formStatus: BeritaFormStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (berita) {
        final updatedList = state.beritaList.map((item) {
          return item.id == berita.id ? berita : item;
        }).toList();
        
        emit(state.copyWith(
          formStatus: BeritaFormStatus.success,
          message: 'Berita berhasil diperbarui',
          beritaList: updatedList,
        ));
      },
    );
  }

  Future<void> _onCreateBerita(
    CreateBeritaEvent event,
    Emitter<BeritaState> emit,
  ) async {
    emit(state.copyWith(formStatus: BeritaFormStatus.loading));

    final result = await createBerita(event.berita);

    result.fold(
      (failure) => emit(state.copyWith(
        formStatus: BeritaFormStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (berita) {
        emit(state.copyWith(
          formStatus: BeritaFormStatus.success,
          message: 'Berita berhasil ditambahkan',
          beritaList: [berita, ...state.beritaList],
        ));
      },
    );
  }

  Future<void> _onLoadBeritaList(
    LoadBeritaList event,
    Emitter<BeritaState> emit,
  ) async {
    emit(state.copyWith(
      status: BeritaStatus.loading,
      page: 1,
      hasReachedMax: false,
      beritaList: [],
    ));

    final result = await repository.getAllBerita(
      query: event.query,
      page: 1,
      perPage: 10,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: BeritaStatus.failure,
        message: _mapFailureToMessage(failure),
      )),
      (beritaList) => emit(state.copyWith(
        status: BeritaStatus.success,
        beritaList: beritaList,
        hasReachedMax: beritaList.length < 10,
      )),
    );
  }

  Future<void> _onLoadMoreBerita(
    LoadMoreBerita event,
    Emitter<BeritaState> emit,
  ) async {
    if (state.hasReachedMax || state.isFetchingMore) return;

    emit(state.copyWith(isFetchingMore: true));

    final nextPage = state.page + 1;
    final result = await repository.getAllBerita(
      query: event.query,
      page: nextPage,
      perPage: 10,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        isFetchingMore: false,
        message: _mapFailureToMessage(failure),
      )),
      (beritaList) {
        if (beritaList.isEmpty) {
          emit(state.copyWith(
            isFetchingMore: false,
            hasReachedMax: true,
          ));
        } else {
          emit(state.copyWith(
            isFetchingMore: false,
            beritaList: [...state.beritaList, ...beritaList],
            page: nextPage,
            hasReachedMax: beritaList.length < 10,
          ));
        }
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
