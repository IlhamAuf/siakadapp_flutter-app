import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http_parser/http_parser.dart' show MediaType;
import '../../../../core/error/failures.dart';
import '../datasources/upload_remote_datasource.dart';

// Alias for Dio's MediaType to avoid conflicts
typedef DioMediaType = MediaType;

abstract class UploadRepository {
  Future<Either<Failure, String>> uploadProfilePhoto(String filePath);
}

@LazySingleton(as: UploadRepository)
class UploadRepositoryImpl implements UploadRepository {
  final UploadRemoteDataSource remoteDataSource;

  UploadRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, String>> uploadProfilePhoto(String filePath) async {
    try {
      // Use XFile to read bytes - works on both web and mobile
      final xFile = XFile(filePath);
      final bytes = await xFile.readAsBytes();
      final fileName = filePath.split('/').last.split('\\').last; // Handle both / and \
      
      // Detect content type from file extension
      String contentType = 'image/jpeg'; // default
      final extension = fileName.toLowerCase().split('.').last;
      if (extension == 'png') {
        contentType = 'image/png';
      } else if (extension == 'jpg' || extension == 'jpeg') {
        contentType = 'image/jpeg';
      }
      
      final multipartFile = MultipartFile.fromBytes(
        bytes,
        filename: fileName.isEmpty ? 'upload.jpg' : fileName,
        contentType: DioMediaType.parse(contentType),
      );

      final response = await remoteDataSource.uploadProfilePhoto(multipartFile);
      return Right(response.data.fileUrl);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Failure _handleDioError(DioException e) {
    if (e.response?.statusCode == 401) {
      return const UnauthorizedFailure();
    } else if (e.response?.statusCode == 413) {
      return const ValidationFailure('Ukuran file terlalu besar');
    } else if (e.response?.statusCode == 400) {
      return ValidationFailure(
        (e.response?.data?['error'] as String?) ??
        (e.response?.data?['message'] as String?) ??
        'File tidak valid',
      );
    }
    return ServerFailure(
      (e.response?.data?['error'] as String?) ??
      (e.response?.data?['message'] as String?) ??
      'Gagal upload foto',
    );
  }
}
