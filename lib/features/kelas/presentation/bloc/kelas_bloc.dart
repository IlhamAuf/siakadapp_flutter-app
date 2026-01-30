import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/kelas.dart';
import '../../domain/usecases/create_kelas.dart';
import '../../domain/usecases/delete_kelas.dart';
import '../../domain/usecases/get_kelas.dart';
import '../../domain/usecases/update_kelas.dart';
import '../../../mata_kuliah/domain/repositories/mata_kuliah_repository.dart';
import '../../../dosen/domain/repositories/dosen_repository.dart';
import '../../../mata_kuliah/domain/entities/mata_kuliah.dart';
import '../../../dosen/domain/entities/dosen.dart';
import '../../data/models/kelas_model.dart';
import '../../../jadwal/domain/repositories/jadwal_repository.dart';

import 'kelas_event.dart';
import 'kelas_state.dart';

@injectable
class KelasBloc extends Bloc<KelasEvent, KelasState> {
  final GetKelas getKelas;
  final CreateKelas createKelas;
  final UpdateKelas updateKelas;
  final DeleteKelas deleteKelas;

  final MataKuliahRepository mataKuliahRepository;
  final DosenRepository dosenRepository;
  final JadwalRepository jadwalRepository;

  KelasBloc({
    required this.getKelas,
    required this.createKelas,
    required this.updateKelas,
    required this.deleteKelas,
    required this.mataKuliahRepository,
    required this.dosenRepository,
    required this.jadwalRepository,
  }) : super(KelasInitial()) {
    on<GetKelasEvent>(_onGetKelas);
    on<CreateKelasEvent>(_onCreateKelas);
    on<UpdateKelasEvent>(_onUpdateKelas);
    on<DeleteKelasEvent>(_onDeleteKelas);
    on<GetJadwalByKelasEvent>(_onGetJadwalByKelas);
  }

  Future<void> _onGetKelas(GetKelasEvent event, Emitter<KelasState> emit) async {
    emit(KelasLoading());
    
    // 1. Fetch Kelas List
    final kelasResult = await getKelas(NoParams());
    
    await kelasResult.fold(
      (failure) async => emit(KelasError(failure.message)),
      (kelasList) async {
        // 2. Fetch Related Data
        final mataKuliahResult = await mataKuliahRepository.getAllMataKuliah();
        final dosenResult = await dosenRepository.getAllDosen();
        
        List<MataKuliah> allMataKuliah = [];
        List<Dosen> allDosen = [];
        
        mataKuliahResult.fold((_) {}, (list) {
          allMataKuliah = list.map((model) => MataKuliah(
            matakuliahId: model.matakuliahId,
            kurikulumId: model.kurikulumId,
            kodeMk: model.kodeMk,
            namaMk: model.namaMk,
            sks: model.sks,
            semesterWajib: model.semesterWajib,
            tipeMk: model.tipeMk,
            deskripsi: model.deskripsi,
            namaKurikulum: model.namaKurikulum,
          )).toList();
        });
        
        dosenResult.fold((_) {}, (list) {
          allDosen = list.map((model) => Dosen(
            dosenId: model.dosenId,
            prodiId: model.prodiId,
            nidn: model.nidn,
            namaDosen: model.namaDosen,
            email: model.email,
            noTelp: model.noTelp,
            namaProdi: model.namaProdi,
          )).toList();
        });
        
        // 3. Map Data to Kelas
        final List<Kelas> enrichedKelasList = kelasList.map((kelas) {
          final mataKuliah = allMataKuliah.firstWhere(
            (mk) => mk.matakuliahId == kelas.matakuliahId,
            orElse: () => const MataKuliah(
              matakuliahId: 0, 
              kurikulumId: 0, 
              kodeMk: '-', 
              namaMk: '-', 
              sks: 0, 
              semesterWajib: 0, 
              tipeMk: '-', 
              deskripsi: '-'
            ),
          );
          
          final dosen = allDosen.firstWhere(
            (d) => d.dosenId == kelas.dosenId,
            orElse: () => const Dosen(
              dosenId: 0, 
              prodiId: 0, 
              nidn: '-', 
              namaDosen: '-', 
              email: '-', 
              noTelp: '-'
            ),
          );

          return Kelas(
            kelasId: kelas.kelasId,
            matakuliahId: kelas.matakuliahId,
            tahunAkademikId: kelas.tahunAkademikId,
            dosenId: kelas.dosenId,
            namaKelas: kelas.namaKelas,
            kodeKelas: (kelas is KelasModel) ? (kelas as KelasModel).kodeKelas : kelas.namaKelas, // Fallback if not model
            kuota: kelas.kuota,
            mataKuliah: mataKuliah,
            dosen: dosen,
          );
        }).toList().cast<Kelas>();

        emit(KelasLoaded(enrichedKelasList));
      },
    );
  }

  Future<void> _onCreateKelas(CreateKelasEvent event, Emitter<KelasState> emit) async {
    emit(KelasLoading());
    final result = await createKelas(event.kelas);
    result.fold(
      (failure) => emit(KelasError(failure.message)),
      (data) {
        emit(const KelasOperationSuccess('Kelas berhasil dibuat'));
        add(GetKelasEvent());
      },
    );
  }

  Future<void> _onUpdateKelas(UpdateKelasEvent event, Emitter<KelasState> emit) async {
    emit(KelasLoading());
    final result = await updateKelas(event.kelas);
    result.fold(
      (failure) => emit(KelasError(failure.message)),
      (data) {
        emit(const KelasOperationSuccess('Kelas berhasil diupdate'));
        add(GetKelasEvent());
      },
    );
  }

  Future<void> _onDeleteKelas(DeleteKelasEvent event, Emitter<KelasState> emit) async {
    emit(KelasLoading());
    final result = await deleteKelas(event.id);
    result.fold(
      (failure) => emit(KelasError(failure.message)),
      (data) {
        emit(const KelasOperationSuccess('Kelas berhasil dihapus'));
        add(GetKelasEvent());
      },
    );
  }

  Future<void> _onGetJadwalByKelas(GetJadwalByKelasEvent event, Emitter<KelasState> emit) async {
    emit(KelasJadwalLoading(event.kelasId));
    final result = await jadwalRepository.getJadwalByKelas(event.kelasId);
    result.fold(
      (failure) => emit(KelasError(failure.message)),
      (jadwalList) => emit(KelasJadwalLoaded(event.kelasId, jadwalList)),
    );
  }
}
