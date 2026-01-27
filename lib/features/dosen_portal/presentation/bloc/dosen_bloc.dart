import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../kelas/data/models/kelas_model.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../../tugas/data/models/tugas_model.dart';
import '../../../tugas/data/models/submission_model.dart';
import '../../../dosen/data/models/dosen_model.dart';
import '../../../krs/data/models/krs_model.dart';
import '../../domain/repositories/dosen_repository.dart';
import '../../../absensi/domain/repositories/absensi_repository.dart';
import '../../../absensi/data/models/pertemuan_model.dart';
import '../../data/models/dosen_absensi_model.dart';
import 'dosen_event.dart';
import 'dosen_state.dart';

@injectable
class DosenPortalBloc extends Bloc<DosenEvent, DosenState> {
  final DosenRepository repository;
  final AbsensiRepository absensiRepository;

  DosenPortalBloc(this.repository, this.absensiRepository) : super(const DosenState()) {
    on<LoadDosenKelas>(_onLoadDosenKelas);
    on<LoadJadwalKelas>(_onLoadJadwalKelas);
    on<LoadTugasKelas>(_onLoadTugasKelas);
    on<LoadSubmissionsTugas>(_onLoadSubmissionsTugas);
    on<GradeSubmissionTugas>(_onGradeSubmissionTugas);
    on<LoadDosenProfile>(_onLoadDosenProfile);
    on<LoadAllKrs>(_onLoadAllKrs);
    on<ApproveKrs>(_onApproveKrs);
    on<CreateJadwal>(_onCreateJadwal);
    on<CreateTugas>(_onCreateTugas);
    // NEW v2.0
    on<UpdateJadwal>(_onUpdateJadwal);
    on<DeleteJadwal>(_onDeleteJadwal);
    on<UpdateTugas>(_onUpdateTugas);
    on<DeleteTugas>(_onDeleteTugas);
    on<UpdateDosenProfile>(_onUpdateDosenProfile);
    on<StartMeeting>(_onStartMeeting);
    on<StopMeeting>(_onStopMeeting);
    on<CheckOngoingMeeting>(_onCheckOngoingMeeting);
    // Validasi Absensi
    on<LoadAbsensiPertemuan>(_onLoadAbsensiPertemuan);
    on<ValidateSingleAbsensi>(_onValidateSingleAbsensi);
    on<BulkValidateAbsensi>(_onBulkValidateAbsensi);
  }


  Future<void> _onLoadDosenKelas(
    LoadDosenKelas event,
    Emitter<DosenState> emit,
  ) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.getDosenKelas();
    result.fold(
      (failure) => emit(state.copyWith(
        status: DosenStatus.failure,
        message: failure.message,
      )),
      (kelas) {
        emit(state.copyWith(
          status: DosenStatus.success,
          dosenKelas: kelas,
        ));
        // Check ongoing meeting for each class
        for (final k in kelas) {
          add(CheckOngoingMeeting(k.kelasId));
        }
      },
    );
  }

  Future<void> _onLoadJadwalKelas(
    LoadJadwalKelas event,
    Emitter<DosenState> emit,
  ) async {
    final result = await repository.getJadwalByKelas(event.kelasId);
    result.fold(
      (failure) => emit(state.copyWith(
        message: failure.message,
      )),
      (jadwal) {
        final newMap = Map<int, List<JadwalModel>>.from(state.jadwalMap ?? {});
        newMap[event.kelasId] = jadwal;
        emit(state.copyWith(
          jadwalMap: newMap,
        ));
      },
    );
  }

  Future<void> _onLoadTugasKelas(
    LoadTugasKelas event,
    Emitter<DosenState> emit,
  ) async {
    final result = await repository.getTugasByKelas(event.kelasId);
    result.fold(
      (failure) => emit(state.copyWith(
        message: failure.message,
      )),
      (tugas) {
        final newMap = Map<int, List<TugasModel>>.from(state.tugasMap ?? {});
        newMap[event.kelasId] = tugas;
        emit(state.copyWith(
          tugasMap: newMap,
        ));
      },
    );
  }

  Future<void> _onLoadSubmissionsTugas(
    LoadSubmissionsTugas event,
    Emitter<DosenState> emit,
  ) async {
    final result = await repository.getSubmissionsByTugas(event.tugasId);
    result.fold(
      (failure) => emit(state.copyWith(
        message: failure.message,
      )),
      (submissions) {
        final newMap = Map<int, List<SubmissionModel>>.from(state.submissionMap ?? {});
        newMap[event.tugasId] = submissions;
        emit(state.copyWith(
          submissionMap: newMap,
        ));
      },
    );
  }

  Future<void> _onGradeSubmissionTugas(
    GradeSubmissionTugas event,
    Emitter<DosenState> emit,
  ) async {
    final result = await repository.gradeSubmission(
      event.submissionId,
      event.nilai,
      event.komentar,
    );
    result.fold(
      (failure) => emit(state.copyWith(message: failure.message)),
      (_) {
        add(LoadSubmissionsTugas(event.tugasId));
      },
    );
  }

  Future<void> _onLoadDosenProfile(
    LoadDosenProfile event,
    Emitter<DosenState> emit,
  ) async {
    final result = await repository.getProfile();
    result.fold(
      (failure) => emit(state.copyWith(message: failure.message)),
      (profile) => emit(state.copyWith(dosenProfile: profile)),
    );
  }

  Future<void> _onLoadAllKrs(
    LoadAllKrs event,
    Emitter<DosenState> emit,
  ) async {
    final result = await repository.getAllKrs();
    result.fold(
      (failure) => emit(state.copyWith(message: failure.message)),
      (krsList) => emit(state.copyWith(krsList: krsList)),
    );
  }

  Future<void> _onApproveKrs(
    ApproveKrs event,
    Emitter<DosenState> emit,
  ) async {
    final result = await repository.approveKrs(
      event.krsId,
      event.disetujui,
      event.catatan,
    );
    result.fold(
      (failure) => emit(state.copyWith(message: failure.message)),
      (_) {
        add(LoadAllKrs());
      },
    );
  }

  Future<void> _onCreateJadwal(CreateJadwal event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.createJadwal(
      event.kelasId,
      event.hari,
      event.jamMulai,
      event.jamSelesai,
      event.ruangan,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: DosenStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: DosenStatus.success, message: 'Jadwal berhasil dibuat'));
        add(LoadJadwalKelas(event.kelasId));
      },
    );
  }

  Future<void> _onCreateTugas(CreateTugas event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.createTugas(
      event.kelasId,
      event.judul,
      event.deskripsi,
      event.jenis,
      event.deadline,
      event.fileSoal,
      event.dibuatOleh,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: DosenStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: DosenStatus.success, message: 'Tugas berhasil dibuat'));
        add(LoadTugasKelas(event.kelasId));
      },
    );
  }

  // ========== NEW HANDLERS v2.0 ==========

  Future<void> _onUpdateJadwal(UpdateJadwal event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.updateJadwal(
      event.jadwalId,
      event.hari,
      event.jamMulai,
      event.jamSelesai,
      event.ruangan,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: DosenStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: DosenStatus.success, message: 'Jadwal berhasil diupdate'));
        add(LoadJadwalKelas(event.kelasId)); // Refresh the jadwal list
      },
    );
  }

  Future<void> _onDeleteJadwal(DeleteJadwal event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.deleteJadwal(event.jadwalId);
    result.fold(
      (failure) => emit(state.copyWith(status: DosenStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: DosenStatus.success, message: 'Jadwal berhasil dihapus'));
        add(LoadJadwalKelas(event.kelasId)); // Refresh list
      },
    );
  }

  Future<void> _onUpdateTugas(UpdateTugas event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.updateTugas(
      event.tugasId,
      event.judul,
      event.deskripsi,
      event.deadline,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: DosenStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: DosenStatus.success, message: 'Tugas berhasil diupdate'));
      },
    );
  }

  Future<void> _onDeleteTugas(DeleteTugas event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.deleteTugas(event.tugasId);
    result.fold(
      (failure) => emit(state.copyWith(status: DosenStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: DosenStatus.success, message: 'Tugas berhasil dihapus'));
        add(LoadTugasKelas(event.kelasId)); // Refresh list
      },
    );
  }

  Future<void> _onUpdateDosenProfile(UpdateDosenProfile event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.updateDosenProfile(event.email, event.noTelp);
    result.fold(
      (failure) => emit(state.copyWith(status: DosenStatus.failure, message: failure.message)),
      (profile) {
        emit(state.copyWith(
          status: DosenStatus.success,
          message: 'Profil berhasil diupdate',
          dosenProfile: profile,
        ));
        // Refresh profile
        add(LoadDosenProfile());
      },
    );
  }

  Future<void> _onStartMeeting(StartMeeting event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await absensiRepository.startPertemuan(event.kelasId, topikMateri: event.topikMateri);
    result.fold(
      (failure) {
        final isAlreadyHeld = failure.message.toLowerCase().contains('sudah') || 
                             failure.message.toLowerCase().contains('already');
        
        if (isAlreadyHeld) {
          final newCompletedMeetings = Map<int, PertemuanModel>.from(state.completedMeetings ?? {});
          // We don't have the full PertemuanModel here, but we can store a dummy one or just the ID
          // Since the UI only checks for the key, this is enough
          newCompletedMeetings[event.kelasId] = PertemuanModel(
            kelasId: event.kelasId,
            namaKelas: '',
            mataKuliah: '',
            kodeMk: '',
            status: 'selesai',
          );
          
          emit(state.copyWith(
            status: DosenStatus.failure,
            message: failure.message,
            completedMeetings: newCompletedMeetings,
          ));
        } else {
          emit(state.copyWith(
            status: DosenStatus.failure,
            message: failure.message,
          ));
        }
      },
      (pertemuan) {
        final newOngoingMeetings = Map<int, PertemuanModel>.from(state.ongoingMeetings ?? {});
        newOngoingMeetings[event.kelasId] = pertemuan;
        emit(state.copyWith(
          status: DosenStatus.success,
          ongoingMeetings: newOngoingMeetings,
          message: 'Pertemuan ke-${pertemuan.pertemuanKe} berhasil dimulai',
        ));
      },
    );
  }

  Future<void> _onStopMeeting(StopMeeting event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await absensiRepository.endPertemuan(event.pertemuanId, catatanDosen: event.catatanDosen);
    result.fold(
      (failure) => emit(state.copyWith(
        status: DosenStatus.failure,
        message: failure.message,
      )),
      (pertemuan) {
        // Remove from ongoing meetings map and add to completed meetings
        final newOngoingMeetings = Map<int, PertemuanModel>.from(state.ongoingMeetings ?? {});
        final newCompletedMeetings = Map<int, PertemuanModel>.from(state.completedMeetings ?? {});
        
        newOngoingMeetings.remove(pertemuan.kelasId);
        newCompletedMeetings[pertemuan.kelasId] = pertemuan;
        
        emit(state.copyWith(
          status: DosenStatus.success,
          ongoingMeetings: newOngoingMeetings,
          completedMeetings: newCompletedMeetings,
          message: 'Pertemuan berhasil diakhiri',
        ));
      },
    );
  }

  Future<void> _onCheckOngoingMeeting(CheckOngoingMeeting event, Emitter<DosenState> emit) async {
    final result = await absensiRepository.getOngoingPertemuan(event.kelasId);
    result.fold(
      (failure) {
        // Silently fail, no ongoing meeting is okay
      },
      (pertemuan) {
        if (pertemuan != null) {
          print('DEBUG: CheckOngoingMeeting for kelasId=${event.kelasId}, status="${pertemuan.status}"');
          // Check if the meeting is completed
          final isCompleted = pertemuan.status.toLowerCase() == 'completed' || 
                             pertemuan.status.toLowerCase() == 'selesai';
          print('DEBUG: isCompleted=$isCompleted');
          
          if (isCompleted) {
            // Add to completed meetings
            final newCompletedMeetings = Map<int, PertemuanModel>.from(state.completedMeetings ?? {});
            newCompletedMeetings[event.kelasId] = pertemuan;
            print('DEBUG: Adding to completedMeetings, count=${newCompletedMeetings.keys.length}');
            emit(state.copyWith(completedMeetings: newCompletedMeetings));
          } else {
            // Add to ongoing meetings
            final newOngoingMeetings = Map<int, PertemuanModel>.from(state.ongoingMeetings ?? {});
            newOngoingMeetings[event.kelasId] = pertemuan;
            print('DEBUG: Adding to ongoingMeetings, count=${newOngoingMeetings.keys.length}');
            emit(state.copyWith(ongoingMeetings: newOngoingMeetings));
          }
        } else {
          print('DEBUG: getOngoingPertemuan returned null for kelasId=${event.kelasId}');
          // Backend returned null - this could mean:
          // 1. No meeting started yet, OR
          // 2. Meeting was already completed
          // Remove from ongoing meetings
          final newOngoingMeetings = Map<int, PertemuanModel>.from(state.ongoingMeetings ?? {});
          newOngoingMeetings.remove(event.kelasId);
          emit(state.copyWith(ongoingMeetings: newOngoingMeetings));
        }
      },
    );
  }

  // ========== VALIDASI ABSENSI HANDLERS ==========

  Future<void> _onLoadAbsensiPertemuan(LoadAbsensiPertemuan event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.getAbsensiByPertemuan(event.pertemuanId);
    result.fold(
      (failure) => emit(state.copyWith(
        status: DosenStatus.failure,
        message: failure.message,
      )),
      (absensiList) {
        final newMap = Map<int, List<DosenAbsensiModel>>.from(state.absensiPertemuanMap ?? {});
        newMap[event.pertemuanId] = absensiList;
        emit(state.copyWith(
          status: DosenStatus.success,
          absensiPertemuanMap: newMap,
        ));
      },
    );
  }

  Future<void> _onValidateSingleAbsensi(ValidateSingleAbsensi event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.validateAbsensi(event.absensiId, event.isValid, event.catatan);
    result.fold(
      (failure) => emit(state.copyWith(
        status: DosenStatus.failure,
        message: failure.message,
      )),
      (_) {
        final statusText = event.isValid ? 'valid' : 'invalid (Alpha)';
        emit(state.copyWith(
          status: DosenStatus.success,
          message: 'Absensi berhasil divalidasi sebagai $statusText',
        ));
        // Refresh absensi list
        add(LoadAbsensiPertemuan(event.pertemuanId));
      },
    );
  }

  Future<void> _onBulkValidateAbsensi(BulkValidateAbsensi event, Emitter<DosenState> emit) async {
    emit(state.copyWith(status: DosenStatus.loading));
    final result = await repository.bulkValidateAbsensi(event.pertemuanId, event.validations);
    result.fold(
      (failure) => emit(state.copyWith(
        status: DosenStatus.failure,
        message: failure.message,
      )),
      (stats) {
        emit(state.copyWith(
          status: DosenStatus.success,
          message: 'Bulk validation berhasil: ${stats['total_valid']} valid, ${stats['total_invalid']} invalid',
        ));
        // Refresh absensi list
        add(LoadAbsensiPertemuan(event.pertemuanId));
      },
    );
  }
}



