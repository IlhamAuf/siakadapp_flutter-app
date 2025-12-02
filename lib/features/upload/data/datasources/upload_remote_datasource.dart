import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class UploadRemoteDataSource {
  final Dio dio;

  UploadRemoteDataSource(@Named('dio') this.dio);

  Future<UploadResponse> uploadProfilePhoto(MultipartFile image) async {
    final formData = FormData.fromMap({
      'image': image,
    });

    final response = await dio.post('/upload/profile', data: formData);
    return UploadResponse.fromJson(response.data as Map<String, dynamic>);
  }
}

class UploadResponse {
  final String message;
  final UploadData data;

  UploadResponse({
    required this.message,
    required this.data,
  });

  factory UploadResponse.fromJson(Map<String, dynamic> json) {
    return UploadResponse(
      message: json['message'] as String,
      data: UploadData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }
}

class UploadData {
  final String fileUrl;
  final String fileName;
  final int fileSize;
  final String contentType;

  UploadData({
    required this.fileUrl,
    required this.fileName,
    required this.fileSize,
    required this.contentType,
  });

  factory UploadData.fromJson(Map<String, dynamic> json) {
    return UploadData(
      fileUrl: json['file_url'] as String,
      fileName: json['file_name'] as String,
      fileSize: json['file_size'] as int,
      contentType: json['content_type'] as String,
    );
  }
}

