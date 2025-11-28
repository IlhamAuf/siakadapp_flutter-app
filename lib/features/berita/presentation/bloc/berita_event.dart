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
