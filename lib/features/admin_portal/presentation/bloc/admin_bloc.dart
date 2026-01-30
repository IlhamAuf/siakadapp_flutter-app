import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/repositories/admin_repository.dart';
import 'admin_event.dart';
import 'admin_state.dart';

@injectable
class AdminPortalBloc extends Bloc<AdminEvent, AdminState> {
  final AdminRepository repository;

  AdminPortalBloc(this.repository) : super(const AdminState()) {
    // Jadwal
    on<LoadAllJadwal>(_onLoadAllJadwal);
    on<LoadJadwalByKelas>(_onLoadJadwalByKelas);
    on<CreateJadwal>(_onCreateJadwal);
    on<UpdateJadwal>(_onUpdateJadwal);
    on<DeleteJadwal>(_onDeleteJadwal);
    // Pertemuan
    on<LoadPertemuanList>(_onLoadPertemuanList);
    on<LoadPertemuanDetail>(_onLoadPertemuanDetail);
    on<CreatePertemuan>(_onCreatePertemuan);
    on<GeneratePertemuanBulk>(_onGeneratePertemuanBulk);
    on<UpdatePertemuan>(_onUpdatePertemuan);
    on<RestartPertemuan>(_onRestartPertemuan);
    on<CancelPertemuan>(_onCancelPertemuan);
    // Ruangan
    on<LoadAvailableRuangan>(_onLoadAvailableRuangan);
    on<LoadAllRuangan>(_onLoadAllRuangan);
    on<CreateRuangan>(_onCreateRuangan);
    on<UpdateRuangan>(_onUpdateRuangan);
    on<DeleteRuangan>(_onDeleteRuangan);
  }

  // ========== JADWAL HANDLERS ==========

  Future<void> _onLoadAllJadwal(LoadAllJadwal event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading, clearMessage: true));
    final result = await repository.getAllJadwal(
      tahunAkademikId: event.tahunAkademikId,
      hari: event.hari,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (allJadwalList) => emit(state.copyWith(status: AdminStatus.success, allJadwalList: allJadwalList, clearMessage: true)),
    );
  }

  Future<void> _onLoadJadwalByKelas(LoadJadwalByKelas event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading, selectedKelasId: event.kelasId, clearMessage: true));
    final result = await repository.getJadwalByKelas(event.kelasId);
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (jadwalList) => emit(state.copyWith(status: AdminStatus.success, jadwalList: jadwalList, clearMessage: true)),
    );
  }

  Future<void> _onCreateJadwal(CreateJadwal event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.createJadwal(
      event.kelasId,
      event.hari,
      event.jamMulai,
      event.jamSelesai,
      event.ruanganId,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Jadwal berhasil dibuat'));
        add(LoadJadwalByKelas(event.kelasId));
      },
    );
  }

  Future<void> _onUpdateJadwal(UpdateJadwal event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.updateJadwal(
      event.jadwalId,
      event.hari,
      event.jamMulai,
      event.jamSelesai,
      event.ruanganId,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Jadwal berhasil diupdate'));
        add(LoadJadwalByKelas(event.kelasId));
      },
    );
  }

  Future<void> _onDeleteJadwal(DeleteJadwal event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.deleteJadwal(event.jadwalId);
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Jadwal berhasil dihapus'));
        add(LoadJadwalByKelas(event.kelasId));
      },
    );
  }

  // ========== PERTEMUAN HANDLERS ==========

  Future<void> _onLoadPertemuanList(LoadPertemuanList event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading, clearMessage: true));
    final kelasId = event.kelasId ?? state.selectedKelasId;
    final result = await repository.getPertemuanList(
      kelasId: kelasId,
      tahunAkademikId: event.tahunAkademikId,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (pertemuanList) => emit(state.copyWith(status: AdminStatus.success, pertemuanList: pertemuanList, clearMessage: true)),
    );
  }

  Future<void> _onLoadPertemuanDetail(LoadPertemuanDetail event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading, clearMessage: true));
    final result = await repository.getPertemuanDetail(event.pertemuanId);
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (pertemuan) => emit(state.copyWith(status: AdminStatus.success, selectedPertemuan: pertemuan, clearMessage: true)),
    );
  }

  Future<void> _onCreatePertemuan(CreatePertemuan event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.createPertemuan(
      kelasId: event.kelasId,
      tahunAkademikId: event.tahunAkademikId,
      pertemuanKe: event.pertemuanKe,
      tanggalPertemuan: event.tanggalPertemuan,
      waktuMulai: event.waktuMulai,
      waktuSelesai: event.waktuSelesai,
      jamMulai: event.jamMulai,
      jamSelesai: event.jamSelesai,
      ruanganId: event.ruanganId,
      status: event.status,
      topikMateri: event.topikMateri,
      catatanDosen: event.catatanDosen,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Pertemuan berhasil dibuat'));
        add(LoadPertemuanList(kelasId: event.kelasId));
      },
    );
  }

  Future<void> _onGeneratePertemuanBulk(GeneratePertemuanBulk event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.generatePertemuanBulk(
      kelasId: event.kelasId,
      tahunAkademikId: event.tahunAkademikId,
      dariPertemuan: event.dariPertemuan,
      sampaiPertemuan: event.sampaiPertemuan,
      tanggalMulai: event.tanggalMulai,
      waktuMulai: event.waktuMulai,
      waktuSelesai: event.waktuSelesai,
      ruanganId: event.ruanganId,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Pertemuan bulk berhasil dibuat'));
        add(LoadPertemuanList(kelasId: event.kelasId));
      },
    );
  }

  Future<void> _onUpdatePertemuan(UpdatePertemuan event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.updatePertemuan(
      event.pertemuanId,
      pertemuanKe: event.pertemuanKe,
      tanggalPertemuan: event.tanggalPertemuan,
      status: event.status,
      topikMateri: event.topikMateri,
      catatanDosen: event.catatanDosen,
      ruanganId: event.ruanganId,
      jamMulai: event.jamMulai,
      jamSelesai: event.jamSelesai,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Pertemuan berhasil diupdate'));
        add(LoadPertemuanList(kelasId: state.selectedKelasId));
      },
    );
  }

  Future<void> _onRestartPertemuan(RestartPertemuan event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.restartPertemuan(event.pertemuanId);
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Pertemuan berhasil di-restart'));
        add(LoadPertemuanList(kelasId: state.selectedKelasId));
      },
    );
  }

  Future<void> _onCancelPertemuan(CancelPertemuan event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.cancelPertemuan(event.pertemuanId);
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Pertemuan berhasil dibatalkan'));
        add(LoadPertemuanList(kelasId: state.selectedKelasId));
      },
    );
  }

  // ========== RUANGAN HANDLERS ==========

  Future<void> _onLoadAvailableRuangan(LoadAvailableRuangan event, Emitter<AdminState> emit) async {
    final result = await repository.getAvailableRuangan();
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (ruanganList) => emit(state.copyWith(ruanganList: ruanganList, clearMessage: true)),
    );
  }

  Future<void> _onLoadAllRuangan(LoadAllRuangan event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading, clearMessage: true));
    final result = await repository.getAllRuangan(activeOnly: event.activeOnly);
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (allRuanganList) => emit(state.copyWith(status: AdminStatus.success, allRuanganList: allRuanganList, clearMessage: true)),
    );
  }

  Future<void> _onCreateRuangan(CreateRuangan event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.createRuangan(
      kodeRuangan: event.kodeRuangan,
      namaRuangan: event.namaRuangan,
      kapasitas: event.kapasitas,
      gedung: event.gedung,
      lantai: event.lantai,
      fasilitas: event.fasilitas,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Ruangan berhasil dibuat'));
        add(const LoadAllRuangan());
      },
    );
  }

  Future<void> _onUpdateRuangan(UpdateRuangan event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.updateRuangan(
      event.ruanganId,
      namaRuangan: event.namaRuangan,
      kapasitas: event.kapasitas,
      gedung: event.gedung,
      lantai: event.lantai,
      fasilitas: event.fasilitas,
      isActive: event.isActive,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Ruangan berhasil diupdate'));
        add(const LoadAllRuangan());
      },
    );
  }

  Future<void> _onDeleteRuangan(DeleteRuangan event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.deleteRuangan(event.ruanganId);
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Ruangan berhasil dihapus'));
        add(const LoadAllRuangan());
      },
    );
  }
}
