import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../mahasiswa/domain/entities/mahasiswa.dart';
import '../../data/datasources/dosen_remote_datasource.dart';

part 'dosen_mahasiswa_event.dart';
part 'dosen_mahasiswa_state.dart';

@injectable
class DosenMahasiswaBloc extends Bloc<DosenMahasiswaEvent, DosenMahasiswaState> {
  final DosenRemoteDataSource remoteDataSource;

  DosenMahasiswaBloc(this.remoteDataSource) : super(DosenMahasiswaInitial()) {
    on<LoadMahasiswaBimbingan>(_onLoadMahasiswaBimbingan);
    on<RefreshMahasiswaBimbingan>(_onRefreshMahasiswaBimbingan);
  }

  Future<void> _onLoadMahasiswaBimbingan(
    LoadMahasiswaBimbingan event,
    Emitter<DosenMahasiswaState> emit,
  ) async {
    emit(DosenMahasiswaLoading());
    try {
      final response = await remoteDataSource.getMahasiswaBimbingan();
      
      // Convert dynamic response to List<Mahasiswa>
      final mahasiswaList = (response.data as List)
          .map((json) => _parseMahasiswa(json))
          .toList();
      
      emit(DosenMahasiswaLoaded(mahasiswaList));
    } catch (e) {
      emit(DosenMahasiswaError(_mapExceptionToFailure(e).message));
    }
  }

  Future<void> _onRefreshMahasiswaBimbingan(
    RefreshMahasiswaBimbingan event,
    Emitter<DosenMahasiswaState> emit,
  ) async {
    // Emit the current state to show data while refreshing
    if (state is DosenMahasiswaLoaded) {
      final currentState = state as DosenMahasiswaLoaded;
      emit(DosenMahasiswaRefreshing(currentState.mahasiswa));
    } else {
      emit(DosenMahasiswaLoading());
    }

    try {
      final response = await remoteDataSource.getMahasiswaBimbingan();
      
      // Convert dynamic response to List<Mahasiswa>
      final mahasiswaList = (response.data as List)
          .map((json) => _parseMahasiswa(json))
          .toList();
      
      emit(DosenMahasiswaLoaded(mahasiswaList));
    } catch (e) {
      // If refresh fails, keep the old data if available
      if (state is DosenMahasiswaRefreshing) {
        final currentState = state as DosenMahasiswaRefreshing;
        emit(DosenMahasiswaLoaded(currentState.mahasiswa));
      } else {
        emit(DosenMahasiswaError(_mapExceptionToFailure(e).message));
      }
    }
  }

  Mahasiswa _parseMahasiswa(dynamic json) {
    final map = json as Map<String, dynamic>;
    return Mahasiswa(
      mahasiswaId: map['mahasiswa_id'] ?? 0,
      prodiId: map['prodi_id'] ?? 0,
      dosenPaId: map['dosen_pa_id'],
      nim: map['nim'] ?? '',
      namaMahasiswa: map['nama_mahasiswa'] ?? '',
      angkatan: map['angkatan'] ?? 0,
      email: map['email'] ?? '',
      noTelp: map['no_telp'] ?? '',
      alamat: map['alamat'] ?? '',
      statusMahasiswa: map['status_mahasiswa'] ?? '',
      ipkKumulatif: map['ipk_kumulatif']?.toDouble(),
      totalSksLulus: map['total_sks_lulus'],
      namaProdi: map['nama_prodi'],
      namaDosenPa: map['nama_dosen_pa'],
    );
  }

  Failure _mapExceptionToFailure(dynamic error) {
    if (error is ServerFailure) {
      return error;
    } else if (error is NetworkFailure) {
      return error;
    } else {
      return ServerFailure('Gagal memuat data mahasiswa: ${error.toString()}');
    }
  }
}
