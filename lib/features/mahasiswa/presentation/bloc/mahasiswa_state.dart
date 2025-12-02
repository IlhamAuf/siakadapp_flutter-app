part of 'mahasiswa_bloc.dart';

enum MahasiswaStatus { initial, loading, success, failure }

class MahasiswaState extends Equatable {
  final MahasiswaStatus status;
  final List<MahasiswaModel> mahasiswaList;
  final List<ProgramStudiModel> prodiList;
  final List<DosenModel> dosenList;
  final String? message;
  final bool hasReachedMax;
  final int currentPage;
  final int totalData;

  const MahasiswaState({
    this.status = MahasiswaStatus.initial,
    this.mahasiswaList = const [],
    this.prodiList = const [],
    this.dosenList = const [],
    this.message,
    this.hasReachedMax = false,
    this.currentPage = 1,
    this.totalData = 0,
    this.mahasiswaProfile,
    this.uploadedPhotoUrl,
  });

  final MahasiswaModel? mahasiswaProfile;
  final String? uploadedPhotoUrl;

  MahasiswaState copyWith({
    MahasiswaStatus? status,
    List<MahasiswaModel>? mahasiswaList,
    List<ProgramStudiModel>? prodiList,
    List<DosenModel>? dosenList,
    String? message,
    bool? hasReachedMax,
    int? currentPage,
    int? totalData,
    MahasiswaModel? mahasiswaProfile,
    String? uploadedPhotoUrl,
  }) {
    return MahasiswaState(
      status: status ?? this.status,
      mahasiswaList: mahasiswaList ?? this.mahasiswaList,
      prodiList: prodiList ?? this.prodiList,
      dosenList: dosenList ?? this.dosenList,
      message: message,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
      totalData: totalData ?? this.totalData,
      mahasiswaProfile: mahasiswaProfile ?? this.mahasiswaProfile,
      uploadedPhotoUrl: uploadedPhotoUrl ?? this.uploadedPhotoUrl,
    );
  }

  @override
  List<Object?> get props => [
        status,
        mahasiswaList,
        prodiList,
        dosenList,
        message,
        hasReachedMax,
        currentPage,
        totalData,
        mahasiswaProfile,
        uploadedPhotoUrl,
      ];
}
