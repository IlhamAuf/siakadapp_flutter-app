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
