// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'absensi_remote_datasource.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class _AbsensiRemoteDataSource implements AbsensiRemoteDataSource {
  _AbsensiRemoteDataSource(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<void> absenMasuk({
    required int krsId,
    required int pertemuanKe,
    required double latitude,
    required double longitude,
    required String status,
    required File foto,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(MapEntry(
      'krs_id',
      krsId.toString(),
    ));
    _data.fields.add(MapEntry(
      'pertemuan_ke',
      pertemuanKe.toString(),
    ));
    _data.fields.add(MapEntry(
      'latitude',
      latitude.toString(),
    ));
    _data.fields.add(MapEntry(
      'longitude',
      longitude.toString(),
    ));
    _data.fields.add(MapEntry(
      'status',
      status,
    ));
    _data.files.add(MapEntry(
      'foto',
      MultipartFile.fromFileSync(
        foto.path,
        filename: foto.path.split(Platform.pathSeparator).last,
      ),
    ));
    await _dio.fetch<void>(_setStreamType<void>(Options(
      method: 'POST',
      headers: _headers,
      extra: _extra,
      contentType: 'multipart/form-data',
    )
        .compose(
          _dio.options,
          '/my/absensi',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        ))));
  }

  @override
  Future<ApiResponse<NextMeetingModel>> getNextMeeting(int krsId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'krs_id': krsId};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiResponse<NextMeetingModel>>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              '/my/absensi/next',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            ))));
    final value = ApiResponse<NextMeetingModel>.fromJson(
      _result.data!,
      (json) => NextMeetingModel.fromJson(json as Map<String, dynamic>),
    );
    return value;
  }

  @override
  Future<AbsensiResponse> getAbsensiByKrs(int krsId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio
        .fetch<Map<String, dynamic>>(_setStreamType<AbsensiResponse>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              '/my/absensi/krs/${krsId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            ))));
    final value = AbsensiResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AbsensiStatsResponse> getAbsensiStats(int? tahunAkademikId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'tahun_akademik_id': tahunAkademikId
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<AbsensiStatsResponse>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              '/my/absensi/stats',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            ))));
    final value = AbsensiStatsResponse.fromJson(_result.data!);
    return value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(
    String dioBaseUrl,
    String? baseUrl,
  ) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
