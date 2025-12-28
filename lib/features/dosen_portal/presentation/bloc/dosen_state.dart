import 'package:equatable/equatable.dart';
import '../../../kelas/data/models/kelas_model.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../tugas/data/models/tugas_model.dart';
import '../../../tugas/data/models/submission_model.dart';
import '../../../dosen/data/models/dosen_model.dart';
import '../../../krs/data/models/krs_model.dart';
import '../../../absensi/data/models/pertemuan_model.dart';

enum DosenStatus { initial, loading, success, failure }

class DosenState extends Equatable {
  final DosenStatus status;
  final List<KelasModel> dosenKelas;
  final List<JadwalModel> jadwalKelas; // For single class view if needed
  final Map<int, List<JadwalModel>> jadwalMap; // Cache for class schedules
  final Map<int, List<TugasModel>> tugasMap; // Cache for class assignments
  final Map<int, List<SubmissionModel>> submissionMap; // Cache for task submissions
  final DosenModel? dosenProfile;
  final List<KrsModel> krsList; // For Perwalian
  final String? message;

  final Map<int, PertemuanModel> ongoingMeetings; // kelasId -> PertemuanModel

  const DosenState({
    this.status = DosenStatus.initial,
    this.dosenKelas = const [],
    this.jadwalKelas = const [],
    this.jadwalMap = const {},
    this.tugasMap = const {},
    this.submissionMap = const {},
    this.dosenProfile,
    this.krsList = const [],
    this.ongoingMeetings = const {},
    this.message,
  });

  DosenState copyWith({
    DosenStatus? status,
    List<KelasModel>? dosenKelas,
    List<JadwalModel>? jadwalKelas,
    Map<int, List<JadwalModel>>? jadwalMap,
    Map<int, List<TugasModel>>? tugasMap,
    Map<int, List<SubmissionModel>>? submissionMap,
    DosenModel? dosenProfile,
    List<KrsModel>? krsList,
    Map<int, PertemuanModel>? ongoingMeetings,
    String? message,
  }) {
    return DosenState(
      status: status ?? this.status,
      dosenKelas: dosenKelas ?? this.dosenKelas,
      jadwalKelas: jadwalKelas ?? this.jadwalKelas,
      jadwalMap: jadwalMap ?? this.jadwalMap,
      tugasMap: tugasMap ?? this.tugasMap,
      submissionMap: submissionMap ?? this.submissionMap,
      dosenProfile: dosenProfile ?? this.dosenProfile,
      krsList: krsList ?? this.krsList,
      ongoingMeetings: ongoingMeetings ?? this.ongoingMeetings,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, dosenKelas, jadwalKelas, jadwalMap, tugasMap, submissionMap, dosenProfile, krsList, ongoingMeetings, message];
}
