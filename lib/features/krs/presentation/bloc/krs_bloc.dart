import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/approve_krs.dart';
import '../../domain/usecases/create_krs.dart';
import '../../domain/usecases/create_student_krs.dart';
import '../../domain/usecases/delete_krs.dart';
import '../../domain/usecases/delete_student_krs.dart';
import '../../domain/usecases/get_all_krs.dart';
import '../../domain/usecases/get_student_krs.dart';
import '../../../mahasiswa/domain/repositories/mahasiswa_repository.dart';
import '../../../kelas/domain/repositories/kelas_repository.dart';
import '../../../tahun_akademik/domain/repositories/tahun_akademik_repository.dart';
import '../../../mata_kuliah/domain/repositories/mata_kuliah_repository.dart';
import '../../../dosen/domain/repositories/dosen_repository.dart';
import '../../../mahasiswa/data/models/mahasiswa_model.dart';
import '../../../kelas/domain/entities/kelas.dart';
import '../../../tahun_akademik/data/models/tahun_akademik_model.dart';
import '../../../mata_kuliah/data/models/mata_kuliah_model.dart';
import '../../../dosen/data/models/dosen_model.dart';
import '../../domain/entities/krs.dart';
import 'krs_event.dart';
import 'krs_state.dart';

@injectable
class KrsBloc extends Bloc<KrsEvent, KrsState> {
  final GetAllKrs getAllKrs;
  final CreateKrs createKrs;
  final ApproveKrs approveKrs;
  final DeleteKrs deleteKrs;
  final GetStudentKrs getStudentKrs;
  final CreateStudentKrs createStudentKrs;
  final DeleteStudentKrs deleteStudentKrs;
  final MahasiswaRepository mahasiswaRepository;
  final KelasRepository kelasRepository;
  final TahunAkademikRepository tahunAkademikRepository;
  final MataKuliahRepository mataKuliahRepository;
  final DosenRepository dosenRepository;

  KrsBloc({
    required this.getAllKrs,
    required this.createKrs,
    required this.approveKrs,
    required this.deleteKrs,
    required this.getStudentKrs,
    required this.createStudentKrs,
    required this.deleteStudentKrs,
    required this.mahasiswaRepository,
    required this.kelasRepository,
    required this.tahunAkademikRepository,
    required this.mataKuliahRepository,
    required this.dosenRepository,
  }) : super(const KrsState()) {
    on<GetKrsList>(_onGetKrsList);
    on<LoadKrsForm>(_onLoadKrsForm);
    on<CreateKrsEvent>(_onCreateKrs);
    on<ApproveKrsEvent>(_onApproveKrs);
    on<DeleteKrsEvent>(_onDeleteKrs);
    on<GetStudentKrsList>(_onGetStudentKrsList);
    on<CreateStudentKrsEvent>(_onCreateStudentKrs);
    on<DeleteStudentKrsEvent>(_onDeleteStudentKrs);
    on<LoadStudentKrsForm>(_onLoadStudentKrsForm);
  }

  Future<void> _onLoadStudentKrsForm(LoadStudentKrsForm event, Emitter<KrsState> emit) async {
    emit(state.copyWith(status: KrsStatus.loading));

    final kelasResult = await kelasRepository.getStudentKelas();
    final mataKuliahResult = await mataKuliahRepository.getAllMataKuliah();
    final dosenResult = await dosenRepository.getAllDosen();

    List<Kelas> kelasList = [];
    List<MataKuliahModel> mataKuliahList = [];
    List<DosenModel> dosenList = [];
    String? errorMessage;

    kelasResult.fold(
      (failure) => errorMessage = failure.message,
      (list) => kelasList = list,
    );

    if (errorMessage != null) {
      emit(state.copyWith(status: KrsStatus.failure, message: errorMessage));
      return;
    }

    mataKuliahResult.fold(
      (failure) => null, // Ignore failure, just don't populate
      (list) => mataKuliahList = list,
    );

    dosenResult.fold(
      (failure) => null, // Ignore failure
      (list) => dosenList = list,
    );

    // Map relations
    final populatedKelasList = kelasList.map((kelas) {
      final mataKuliah = mataKuliahList
          .where((mk) => mk.matakuliahId == kelas.matakuliahId)
          .firstOrNull;
      final dosen = dosenList
          .where((d) => d.dosenId == kelas.dosenId)
          .firstOrNull;

      if (mataKuliah != null || dosen != null) {
        return Kelas(
          kelasId: kelas.kelasId,
          matakuliahId: kelas.matakuliahId,
          tahunAkademikId: kelas.tahunAkademikId,
          dosenId: kelas.dosenId,
          namaKelas: kelas.namaKelas,
          kodeKelas: kelas.kodeKelas,
          kuota: kelas.kuota,
          mataKuliah: mataKuliah?.toEntity(),
          dosen: dosen?.toEntity(),
        );
      }
      return kelas;
    }).toList();

    emit(state.copyWith(
      status: KrsStatus.formReady,
      kelasList: populatedKelasList,
    ));
  }

  Future<void> _onGetStudentKrsList(GetStudentKrsList event, Emitter<KrsState> emit) async {
    emit(state.copyWith(status: KrsStatus.loading));
    
    final krsResult = await getStudentKrs(GetStudentKrsParams(mahasiswaId: event.mahasiswaId));
    
    krsResult.fold(
      (failure) => emit(state.copyWith(status: KrsStatus.failure, message: failure.message)),
      (krsList) => emit(state.copyWith(status: KrsStatus.loaded, krsList: krsList)),
    );
  }

  Future<void> _onCreateStudentKrs(CreateStudentKrsEvent event, Emitter<KrsState> emit) async {
    emit(state.copyWith(status: KrsStatus.loading));
    final result = await createStudentKrs(CreateStudentKrsParams(krs: event.krs));
    result.fold(
      (failure) => emit(state.copyWith(status: KrsStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: KrsStatus.success, message: 'KRS berhasil dibuat'));
        add(GetStudentKrsList(event.krs.mahasiswaId));
      },
    );
  }

  Future<void> _onDeleteStudentKrs(DeleteStudentKrsEvent event, Emitter<KrsState> emit) async {
    emit(state.copyWith(status: KrsStatus.loading));
    final result = await deleteStudentKrs(DeleteStudentKrsParams(id: event.id));
    result.fold(
      (failure) => emit(state.copyWith(status: KrsStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: KrsStatus.success, message: 'KRS berhasil dihapus'));
        add(GetStudentKrsList(event.mahasiswaId));
      },
    );
  }

  Future<void> _onGetKrsList(GetKrsList event, Emitter<KrsState> emit) async {
    emit(state.copyWith(status: KrsStatus.loading));
    
    final krsResult = await getAllKrs(NoParams());
    
    krsResult.fold(
      (failure) => emit(state.copyWith(status: KrsStatus.failure, message: failure.message)),
      (krsList) => emit(state.copyWith(status: KrsStatus.loaded, krsList: krsList)),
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
