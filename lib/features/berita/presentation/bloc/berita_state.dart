part of 'berita_bloc.dart';

enum BeritaStatus { initial, loading, success, failure }
enum BeritaFormStatus { initial, loading, success, failure }

class BeritaState extends Equatable {
  final BeritaStatus status;
  final BeritaFormStatus formStatus;
  final List<Berita> beritaList;
  final List<int> bookmarkedIds;
  final String? message;
  final int page;
  final bool hasReachedMax;
  final bool isFetchingMore;

  const BeritaState({
    this.status = BeritaStatus.initial,
    this.formStatus = BeritaFormStatus.initial,
    this.beritaList = const [],
    this.bookmarkedIds = const [],
    this.message,
    this.page = 1,
    this.hasReachedMax = false,
    this.isFetchingMore = false,
  });

  BeritaState copyWith({
    BeritaStatus? status,
    BeritaFormStatus? formStatus,
    List<Berita>? beritaList,
    List<int>? bookmarkedIds,
    String? message,
    int? page,
    bool? hasReachedMax,
    bool? isFetchingMore,
  }) {
    return BeritaState(
      status: status ?? this.status,
      formStatus: formStatus ?? this.formStatus,
      beritaList: beritaList ?? this.beritaList,
      bookmarkedIds: bookmarkedIds ?? this.bookmarkedIds,
      message: message,
      page: page ?? this.page,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isFetchingMore: isFetchingMore ?? this.isFetchingMore,
    );
  }

  @override
  List<Object?> get props => [
        status,
        formStatus,
        beritaList,
        bookmarkedIds,
        message,
        page,
        hasReachedMax,
        isFetchingMore,
      ];
}
