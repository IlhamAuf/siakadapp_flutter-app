import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../mahasiswa/domain/repositories/mahasiswa_repository.dart';
import '../../../krs/domain/repositories/krs_repository.dart';
import '../../domain/entities/nilai.dart';
import '../../domain/entities/transkrip.dart';
import '../../domain/repositories/nilai_repository.dart';
import 'nilai_event.dart';
import 'nilai_state.dart';

@injectable
class NilaiBloc extends Bloc<NilaiEvent, NilaiState> {
  final MahasiswaRepository mahasiswaRepository;
  final KrsRepository krsRepository;

  NilaiBloc(
    this.repository,
    this.mahasiswaRepository,
    this.krsRepository,
  ) : super(const NilaiState()) {
    on<LoadNilai>(_onLoadNilai);
    on<LoadKHS>(_onLoadKHS);
    on<LoadTranskrip>(_onLoadTranskrip);
  }

  Future<void> _onLoadNilai(LoadNilai event, Emitter<NilaiState> emit) async {
    emit(state.copyWith(status: NilaiStatus.loading));

    final result = await repository.getNilai(tahunAkademikId: event.tahunAkademikId);

    result.fold(
      (failure) => emit(state.copyWith(
        status: NilaiStatus.failure,
        message: failure.message,
      )),
      (nilaiList) => emit(state.copyWith(
        status: NilaiStatus.success,
        nilaiList: nilaiList,
      )),
    );
  }

  Future<void> _onLoadKHS(LoadKHS event, Emitter<NilaiState> emit) async {
    emit(state.copyWith(status: NilaiStatus.loading));

    final result = await repository.getKHS(event.tahunAkademikId);

    result.fold(
      (failure) => emit(state.copyWith(
        status: NilaiStatus.failure,
        message: failure.message,
      )),
      (khs) => emit(state.copyWith(
        status: NilaiStatus.success,
        khs: khs,
      )),
    );
  }

  Future<void> _onLoadTranskrip(LoadTranskrip event, Emitter<NilaiState> emit) async {
    emit(state.copyWith(status: NilaiStatus.loading));

    final result = await repository.getTranskrip();

    await result.fold(
      (failure) async {
        // FALLBACK: If backend error (500), generate client-side
        if (failure.message.contains('500') || failure.message.toLowerCase().contains('gagal')) {
          final fallbackResult = await _generateFallbackTranskrip();
          fallbackResult.fold(
            (f) => emit(state.copyWith(
              status: NilaiStatus.failure,
              message: failure.message, // Return original failure if fallback also fails
            )),
            (transkrip) => emit(state.copyWith(
              status: NilaiStatus.success,
              transkrip: transkrip,
            )),
          );
        } else {
           emit(state.copyWith(
            status: NilaiStatus.failure,
            message: failure.message,
          ));
        }
      },
      (transkrip) async => emit(state.copyWith(
        status: NilaiStatus.success,
        transkrip: transkrip,
      )),
    );
  }

  Future<Either<Failure, Transkrip>> _generateFallbackTranskrip() async {
    try {
      // 1. Get Profile to get Mahasiswa ID
      final profileRes = await mahasiswaRepository.getProfile();
      return await profileRes.fold(
        (f) async => Left(f),
        (profile) async {
          // 2. Get Student KRS to get List of Semesters
          final krsRes = await krsRepository.getStudentKrs(profile.mahasiswaId);
          return await krsRes.fold(
            (f) async => Left(f),
            (krsList) async {
               // 3. Extract Unique Tahun Akademik & Fetch Grades
               // Map to store Year Name and Semester Name by ID
               final Map<int, String> taNames = {};
               final Map<int, String> semNames = {};
               final Set<int> taIds = {};

               for (var krs in krsList) {
                  taIds.add(krs.tahunAkademikId);
                  if (krs.tahunAkademik != null) {
                    taNames[krs.tahunAkademikId] = krs.tahunAkademik!.namaTahun;
                    semNames[krs.tahunAkademikId] = krs.tahunAkademik!.semester;
                  }
               }

               final List<SemesterData> semesterList = [];
               double totalBobotAll = 0;
               int totalSksAll = 0;
               int totalSksLulus = 0;

               for (var taId in taIds) {
                  final nilaiRes = await repository.getNilai(tahunAkademikId: taId);
                  
                  // Use fold simply to extract list or empty
                  List<Nilai> nilaiList = [];
                  nilaiRes.fold((_) {}, (r) => nilaiList = r);
                  
                  if (nilaiList.isNotEmpty) {
                    double totalBobotSem = 0;
                    int totalSksSem = 0;
                    
                    for (var n in nilaiList) {
                      final bobot = n.nilaiBobot ?? 0.0;
                      final sks = n.sks;
                      totalBobotSem += (bobot * sks);
                      totalSksSem += sks;
                      
                      totalBobotAll += (bobot * sks);
                      totalSksAll += sks;
                      if (bobot >= 1.0) totalSksLulus += sks;
                    }

                    final ipSem = totalSksSem > 0 ? totalBobotSem / totalSksSem : 0.0;
                    
                    semesterList.add(SemesterData(
                      tahunAkademik: taNames[taId] ?? 'Unknown',
                      semester: semNames[taId] ?? '-',
                      ipSemester: ipSem,
                      sks: totalSksSem,
                      nilaiList: nilaiList,
                    ));
                  }
               }

               // Sort semester newest first
               semesterList.sort((a, b) => b.tahunAkademik.compareTo(a.tahunAkademik));

               final ipk = totalSksAll > 0 ? totalBobotAll / totalSksAll : 0.0;
               
               return Right(Transkrip(
                 ipk: ipk,
                 totalSksLulus: totalSksLulus,
                 semesterList: semesterList,
               ));
            }
          );
        }
      );
    } catch (e) {
      return Left(ServerFailure('Fallback error: $e'));
    }
  }
}
