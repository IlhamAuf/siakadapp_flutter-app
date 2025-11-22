import 'package:equatable/equatable.dart';
import '../../domain/entities/krs.dart';
import '../../../mahasiswa/data/models/mahasiswa_model.dart';
import '../../../kelas/domain/entities/kelas.dart';
import '../../../tahun_akademik/data/models/tahun_akademik_model.dart';

enum KrsStatus { initial, loading, loaded, formReady, success, failure }

class KrsState extends Equatable {
  final KrsStatus status;
  final List<Krs> krsList;
  final List<MahasiswaModel> mahasiswaList;
  final List<Kelas> kelasList;
  final List<TahunAkademikModel> tahunAkademikList;
  final String message;

  const KrsState({
    this.status = KrsStatus.initial,
    this.krsList = const [],
    this.mahasiswaList = const [],
    this.kelasList = const [],
    this.tahunAkademikList = const [],
    this.message = '',
  });

  KrsState copyWith({
    KrsStatus? status,
    List<Krs>? krsList,
    List<MahasiswaModel>? mahasiswaList,
    List<Kelas>? kelasList,
    List<TahunAkademikModel>? tahunAkademikList,
    String? message,
  }) {
    return KrsState(
      status: status ?? this.status,
      krsList: krsList ?? this.krsList,
      mahasiswaList: mahasiswaList ?? this.mahasiswaList,
      kelasList: kelasList ?? this.kelasList,
      tahunAkademikList: tahunAkademikList ?? this.tahunAkademikList,
      message: message ?? this.message,
    );
  }

  @override
  List<Object> get props => [status, krsList, mahasiswaList, kelasList, tahunAkademikList, message];
}

class KrsInitial extends KrsState {}
class KrsLoading extends KrsState {}
class KrsLoaded extends KrsState {
  const KrsLoaded(List<Krs> krsList) : super(status: KrsStatus.loaded, krsList: krsList);
}
class KrsSuccess extends KrsState {
  const KrsSuccess(String message) : super(status: KrsStatus.success, message: message);
}
class KrsError extends KrsState {
  const KrsError(String message) : super(status: KrsStatus.failure, message: message);
}
