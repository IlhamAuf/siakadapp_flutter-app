import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/berita.dart';

abstract class BeritaRepository {
  Future<Either<Failure, List<Berita>>> getAllBerita({
    int? page,
    int? perPage,
    String? query,
  });
  Future<Either<Failure, Berita>> createBerita(Berita berita);
  Future<Either<Failure, Berita>> updateBerita(Berita berita);
  Future<Either<Failure, List<int>>> getBookmarkedIds();
  Future<Either<Failure, void>> saveBookmark(int id);
  Future<Either<Failure, void>> removeBookmark(int id);
}
