import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_pembayaran.dart';
import '../../domain/repositories/pembayaran_repository.dart';
import '../../../mahasiswa/domain/repositories/mahasiswa_repository.dart';
import '../../../tagihan/domain/repositories/tagihan_repository.dart';
import '../../../mahasiswa/data/models/mahasiswa_model.dart';
import '../../../tagihan/domain/entities/tagihan.dart';
import 'pembayaran_event.dart';
import 'pembayaran_state.dart';

@injectable
class PembayaranBloc extends Bloc<PembayaranEvent, PembayaranState> {
  final GetPembayaran getPembayaran;
  final PembayaranRepository pembayaranRepository;
  final MahasiswaRepository mahasiswaRepository;
  final TagihanRepository tagihanRepository;

  PembayaranBloc({
    required this.getPembayaran,
    required this.pembayaranRepository,
    required this.mahasiswaRepository,
    required this.tagihanRepository,
  }) : super(const PembayaranState()) {
    on<GetPembayaranList>(_onGetPembayaranList);
    on<LoadPembayaranForm>(_onLoadPembayaranForm);
    on<CreatePembayaranEvent>(_onCreatePembayaran);
  }

  Future<void> _onGetPembayaranList(GetPembayaranList event, Emitter<PembayaranState> emit) async {
    emit(state.copyWith(status: PembayaranStatus.loading));
    final result = await getPembayaran(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(status: PembayaranStatus.failure, message: failure.message)),
      (pembayaranList) => emit(state.copyWith(status: PembayaranStatus.loaded, pembayaranList: pembayaranList)),
    );
  }

  Future<void> _onLoadPembayaranForm(LoadPembayaranForm event, Emitter<PembayaranState> emit) async {
    emit(state.copyWith(status: PembayaranStatus.loading));

    final mahasiswaResult = await mahasiswaRepository.getAllMahasiswa();
    final tagihanResult = await tagihanRepository.getAllTagihan();

    List<MahasiswaModel> mahasiswaList = [];
    List<Tagihan> tagihanList = [];
    String? errorMessage;

    mahasiswaResult.fold(
      (failure) => errorMessage = failure.message,
      (list) => mahasiswaList = list,
    );

    if (errorMessage != null) {
      emit(state.copyWith(status: PembayaranStatus.failure, message: errorMessage));
      return;
    }

    tagihanResult.fold(
      (failure) => errorMessage = failure.message,
      (list) => tagihanList = list,
    );

    if (errorMessage != null) {
      emit(state.copyWith(status: PembayaranStatus.failure, message: errorMessage));
      return;
    }

    emit(state.copyWith(
      status: PembayaranStatus.formReady,
      mahasiswaList: mahasiswaList,
      tagihanList: tagihanList,
    ));
  }

  Future<void> _onCreatePembayaran(CreatePembayaranEvent event, Emitter<PembayaranState> emit) async {
    emit(state.copyWith(status: PembayaranStatus.loading));
    final result = await pembayaranRepository.createPembayaran(event.pembayaran);
    result.fold(
      (failure) => emit(state.copyWith(status: PembayaranStatus.failure, message: failure.message)),
      (_) {
        emit(state.copyWith(status: PembayaranStatus.success, message: 'Pembayaran berhasil dibuat'));
        add(GetPembayaranList());
      },
    );
  }
}
