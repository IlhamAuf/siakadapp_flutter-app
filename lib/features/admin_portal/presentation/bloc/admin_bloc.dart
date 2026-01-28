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
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.getAllJadwal(
      tahunAkademikId: event.tahunAkademikId,
      hari: event.hari,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (allJadwalList) => emit(state.copyWith(status: AdminStatus.success, allJadwalList: allJadwalList)),
    );
  }

  Future<void> _onLoadJadwalByKelas(LoadJadwalByKelas event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading, selectedKelasId: event.kelasId));
    final result = await repository.getJadwalByKelas(event.kelasId);
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (jadwalList) => emit(state.copyWith(status: AdminStatus.success, jadwalList: jadwalList)),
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
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.getPertemuanList(
      kelasId: event.kelasId,
      tahunAkademikId: event.tahunAkademikId,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (pertemuanList) => emit(state.copyWith(status: AdminStatus.success, pertemuanList: pertemuanList)),
    );
  }

  Future<void> _onLoadPertemuanDetail(LoadPertemuanDetail event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.getPertemuanDetail(event.pertemuanId);
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (pertemuan) => emit(state.copyWith(status: AdminStatus.success, selectedPertemuan: pertemuan)),
    );
  }

  Future<void> _onUpdatePertemuan(UpdatePertemuan event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.updatePertemuan(
      event.pertemuanId,
      event.topikMateri,
      event.catatanDosen,
    );
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: AdminStatus.success, message: 'Pertemuan berhasil diupdate'));
        add(const LoadPertemuanList());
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
        add(const LoadPertemuanList());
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
        add(const LoadPertemuanList());
      },
    );
  }

  // ========== RUANGAN HANDLERS ==========

  Future<void> _onLoadAvailableRuangan(LoadAvailableRuangan event, Emitter<AdminState> emit) async {
    final result = await repository.getAvailableRuangan();
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (ruanganList) => emit(state.copyWith(ruanganList: ruanganList)),
    );
  }

  Future<void> _onLoadAllRuangan(LoadAllRuangan event, Emitter<AdminState> emit) async {
    emit(state.copyWith(status: AdminStatus.loading));
    final result = await repository.getAllRuangan(activeOnly: event.activeOnly);
    result.fold(
      (failure) => emit(state.copyWith(status: AdminStatus.failure, message: failure.message)),
      (allRuanganList) => emit(state.copyWith(status: AdminStatus.success, allRuanganList: allRuanganList)),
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
