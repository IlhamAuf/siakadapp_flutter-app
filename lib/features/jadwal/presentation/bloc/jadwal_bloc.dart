import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../data/models/jadwal_model.dart';
import '../../domain/repositories/jadwal_repository.dart';
import '../../../krs/domain/repositories/krs_repository.dart';
import '../../../auth/data/datasources/auth_local_datasource.dart';

part 'jadwal_event.dart';
part 'jadwal_state.dart';

@injectable
class JadwalBloc extends Bloc<JadwalEvent, JadwalState> {
  final JadwalRepository repository;
  final KrsRepository krsRepository;
  final AuthLocalDataSource authLocalDataSource;

  JadwalBloc(
    this.repository,
    this.krsRepository,
    this.authLocalDataSource,
  ) : super(const JadwalState()) {
    on<LoadJadwal>(_onLoadJadwal);
  }

  Future<void> _onLoadJadwal(
    LoadJadwal event,
    Emitter<JadwalState> emit,
  ) async {
    emit(state.copyWith(status: JadwalStatus.loading));
    
    // 1. Try fetching from primary Jadwal endpoint
    final result = await repository.getMyJadwal();
    
    result.fold(
      (failure) => emit(state.copyWith(
        status: JadwalStatus.failure,
        message: failure.message,
      )),
      (data) async {
        // 2. If Jadwal is empty, try fallback to KRS
        if (data.isEmpty) {
          try {
            final user = await authLocalDataSource.getUser();
            if (user?.mahasiswaId != null) {
              final krsResult = await krsRepository.getStudentKrs(user!.mahasiswaId!);
              
              krsResult.fold(
                (krsFailure) {
                  // If fallback also fails, just return empty success
                  emit(state.copyWith(
                    status: JadwalStatus.success,
                    jadwalList: [],
                  ));
                },
                (krsList) {
                  // Map KRS to JadwalModel
                  final fallbackJadwalList = krsList.map((krs) {
                    return JadwalModel(
                      jadwalId: 0, // Placeholder
                      krsId: krs.krsId,
                      kelasId: krs.kelasId,
                      namaKelas: krs.kelas?.namaKelas ?? '-',
                      mataKuliah: krs.mataKuliah?.namaMk ?? '-',
                      kodeMk: krs.mataKuliah?.kodeMk ?? '-',
                      sks: krs.mataKuliah?.sks ?? 0,
                      dosen: krs.kelas?.dosen?.namaDosen ?? '-',
                      hari: '-', // Placeholder as KRS doesn't have schedule info
                      jamMulai: '00:00',
                      jamSelesai: '00:00',
                      ruangan: '-',
                      tahunAkademik: krs.tahunAkademik?.namaTahun ?? '-',
                    );
                  }).toList();

                  emit(state.copyWith(
                    status: JadwalStatus.success,
                    jadwalList: fallbackJadwalList,
                  ));
                },
              );
            } else {
              // No mahasiswaId, return empty
              emit(state.copyWith(
                status: JadwalStatus.success,
                jadwalList: [],
              ));
            }
          } catch (e) {
            // Error in fallback, return empty
            emit(state.copyWith(
              status: JadwalStatus.success,
              jadwalList: [],
            ));
          }
        } else {
          // Jadwal found, return it
          emit(state.copyWith(
            status: JadwalStatus.success,
            jadwalList: data,
          ));
        }
      },
    );
  }
}
