part of 'berita_bloc.dart';

abstract class BeritaEvent extends Equatable {
  const BeritaEvent();

  @override
  List<Object?> get props => [];
}

class LoadBeritaList extends BeritaEvent {
  final String? query;

  const LoadBeritaList({this.query});

  @override
  List<Object?> get props => [query];
}

class LoadMoreBerita extends BeritaEvent {
  final String? query;

  const LoadMoreBerita({this.query});

  @override
  List<Object?> get props => [query];
}

class CreateBeritaEvent extends BeritaEvent {
  final Berita berita;

  const CreateBeritaEvent(this.berita);

  @override
  List<Object?> get props => [berita];
}

class UpdateBeritaEvent extends BeritaEvent {
  final Berita berita;

  const UpdateBeritaEvent(this.berita);

  @override
  List<Object?> get props => [berita];
}

class LoadBookmarks extends BeritaEvent {}

class ToggleBookmark extends BeritaEvent {
  final int id;

  const ToggleBookmark(this.id);

  @override
  List<Object?> get props => [id];
}
