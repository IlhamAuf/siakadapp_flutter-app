import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/approve_krs.dart';
import '../../domain/usecases/create_krs.dart';
import '../../domain/usecases/delete_krs.dart';
import '../../domain/usecases/get_all_krs.dart';
import '../../../mahasiswa/domain/repositories/mahasiswa_repository.dart';
import '../../../kelas/domain/repositories/kelas_repository.dart';
import '../../../tahun_akademik/domain/repositories/tahun_akademik_repository.dart';
import '../../../mahasiswa/data/models/mahasiswa_model.dart';
import '../../../kelas/domain/entities/kelas.dart';
import '../../../tahun_akademik/data/models/tahun_akademik_model.dart';
import '../../../mahasiswa/domain/entities/mahasiswa.dart';
import '../../domain/entities/krs.dart';
import 'krs_event.dart';
import 'krs_state.dart';

@injectable
class KrsBloc extends Bloc<KrsEvent, KrsState> {
  final GetAllKrs getAllKrs;
  final CreateKrs createKrs;
  final ApproveKrs approveKrs;
  final DeleteKrs deleteKrs;
  final MahasiswaRepository mahasiswaRepository;
  final KelasRepository kelasRepository;
  final TahunAkademikRepository tahunAkademikRepository;

  KrsBloc({
    required this.getAllKrs,
    required this.createKrs,
    required this.approveKrs,
    required this.deleteKrs,
    required this.mahasiswaRepository,
    required this.kelasRepository,
    required this.tahunAkademikRepository,
  }) : super(const KrsState()) {
    on<GetKrsList>(_onGetKrsList);
    on<LoadKrsForm>(_onLoadKrsForm);
    on<CreateKrsEvent>(_onCreateKrs);
    on<ApproveKrsEvent>(_onApproveKrs);
    on<DeleteKrsEvent>(_onDeleteKrs);
  }

  Future<void> _onGetKrsList(GetKrsList event, Emitter<KrsState> emit) async {
    emit(state.copyWith(status: KrsStatus.loading));
    
    // 1. Fetch KRS List
    final krsResult = await getAllKrs(NoParams());
    
    await krsResult.fold(
      (failure) async => emit(state.copyWith(status: KrsStatus.failure, message: failure.message)),
      (krsList) async {
        // 2. Fetch Related Data
        // We need to fetch all Mahasiswa and Kelas to map them to KRS
        // This is not ideal for performance but necessary since backend doesn't return nested objects
        
        final mahasiswaResult = await mahasiswaRepository.getAllMahasiswa();
        final kelasResult = await kelasRepository.getKelas();
        
        List<MahasiswaModel> allMahasiswa = [];
        List<Kelas> allKelas = [];
        
        mahasiswaResult.fold((_) {}, (list) => allMahasiswa = list);
        kelasResult.fold((_) {}, (list) => allKelas = list);
        
        // 3. Map Data to KRS
        final List<Krs> enrichedKrsList = krsList.map((krs) {
          final mahasiswaModel = allMahasiswa.firstWhere(
            (m) => m.mahasiswaId == krs.mahasiswaId,
            orElse: () => const MahasiswaModel(
              mahasiswaId: 0, 
              prodiId: 0, 
              dosenPaId: 0, 
              nim: '-', 
              namaMahasiswa: '-', 
              angkatan: 0, 
              email: '-', 
              statusMahasiswa: '-', 
              ipkKumulatif: 0, 
              totalSksLulus: 0
            ),
          );
          
          final mahasiswa = Mahasiswa(
            mahasiswaId: mahasiswaModel.mahasiswaId,
            prodiId: mahasiswaModel.prodiId,
            dosenPaId: mahasiswaModel.dosenPaId,
            nim: mahasiswaModel.nim,
            namaMahasiswa: mahasiswaModel.namaMahasiswa,
            angkatan: mahasiswaModel.angkatan,
            email: mahasiswaModel.email,
            noTelp: mahasiswaModel.noTelp ?? '-',
            alamat: mahasiswaModel.alamat ?? '-',
            statusMahasiswa: mahasiswaModel.statusMahasiswa,
            ipkKumulatif: mahasiswaModel.ipkKumulatif,
            totalSksLulus: mahasiswaModel.totalSksLulus,
            namaProdi: mahasiswaModel.namaProdi,
            namaDosenPa: mahasiswaModel.namaDosenPa,
          );
          
          final kelas = allKelas.firstWhere(
            (k) => k.kelasId == krs.kelasId,
            orElse: () => const Kelas(
              kelasId: 0, 
              matakuliahId: 0, 
              tahunAkademikId: 0, 
              dosenId: 0, 
              namaKelas: '-', 
              kuota: 0, 
            ),
          );

          // Mata Kuliah is inside Kelas
          final mataKuliah = kelas.mataKuliah;

          return Krs(
            krsId: krs.krsId,
            mahasiswaId: krs.mahasiswaId,
            kelasId: krs.kelasId,
            tahunAkademikId: krs.tahunAkademikId,
            statusPersetujuan: krs.statusPersetujuan,
            disetujuiOlehDosenPa: krs.disetujuiOlehDosenPa,
            waktuPengambilan: krs.waktuPengambilan,
            mahasiswa: mahasiswa,
            kelas: kelas,
            mataKuliah: mataKuliah,
          );
        }).toList();

        emit(state.copyWith(status: KrsStatus.loaded, krsList: enrichedKrsList));
      },
    );
  }

  Future<void> _onLoadKrsForm(LoadKrsForm event, Emitter<KrsState> emit) async {
    emit(state.copyWith(status: KrsStatus.loading));

    final mahasiswaResult = await mahasiswaRepository.getAllMahasiswa();
    final kelasResult = await kelasRepository.getKelas();
    final tahunAkademikResult = await tahunAkademikRepository.getAllTahunAkademik();

    List<MahasiswaModel> mahasiswaList = [];
    List<Kelas> kelasList = [];
    List<TahunAkademikModel> tahunAkademikList = [];
    String? errorMessage;

    mahasiswaResult.fold(
      (failure) => errorMessage = failure.message,
      (list) => mahasiswaList = list,
    );

    if (errorMessage != null) {
      emit(state.copyWith(status: KrsStatus.failure, message: errorMessage));
      return;
    }

    kelasResult.fold(
      (failure) => errorMessage = failure.message,
      (list) => kelasList = list,
    );

    if (errorMessage != null) {
      emit(state.copyWith(status: KrsStatus.failure, message: errorMessage));
      return;
    }

    tahunAkademikResult.fold(
      (failure) => errorMessage = failure.message,
      (list) => tahunAkademikList = list,
    );

    if (errorMessage != null) {
      emit(state.copyWith(status: KrsStatus.failure, message: errorMessage));
      return;
    }

    emit(state.copyWith(
      status: KrsStatus.formReady,
      mahasiswaList: mahasiswaList,
      kelasList: kelasList,
      tahunAkademikList: tahunAkademikList,
    ));
  }

  Future<void> _onCreateKrs(CreateKrsEvent event, Emitter<KrsState> emit) async {
    emit(state.copyWith(status: KrsStatus.loading));
    final result = await createKrs(CreateKrsParams(krs: event.krs));
    result.fold(
      (failure) => emit(state.copyWith(status: KrsStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: KrsStatus.success, message: 'KRS berhasil dibuat'));
        add(GetKrsList());
      },
    );
  }

  Future<void> _onApproveKrs(ApproveKrsEvent event, Emitter<KrsState> emit) async {
    emit(state.copyWith(status: KrsStatus.loading));
    final result = await approveKrs(ApproveKrsParams(
      id: event.id,
      statusPersetujuan: event.statusPersetujuan,
      disetujuiOlehDosenPa: event.disetujuiOlehDosenPa,
    ));
    result.fold(
      (failure) => emit(state.copyWith(status: KrsStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: KrsStatus.success, message: 'KRS berhasil disetujui'));
        add(GetKrsList());
      },
    );
  }

  Future<void> _onDeleteKrs(DeleteKrsEvent event, Emitter<KrsState> emit) async {
    emit(state.copyWith(status: KrsStatus.loading));
    final result = await deleteKrs(DeleteKrsParams(id: event.id));
    result.fold(
      (failure) => emit(state.copyWith(status: KrsStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: KrsStatus.success, message: 'KRS berhasil dihapus'));
        add(GetKrsList());
      },
    );
  }
}
