import 'package:equatable/equatable.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../data/models/admin_pertemuan_model.dart';
import '../../data/models/admin_jadwal_model.dart';

enum AdminStatus { initial, loading, success, failure }

class AdminState extends Equatable {
  final AdminStatus status;
  final String? message;
  
  // Jadwal
  final List<AdminJadwalModel> allJadwalList;
  final List<JadwalModel> jadwalList;
  final int? selectedKelasId;
  
  // Pertemuan
  final List<AdminPertemuanModel> pertemuanList;
  final AdminPertemuanModel? selectedPertemuan;

  const AdminState({
    this.status = AdminStatus.initial,
    this.message,
    this.allJadwalList = const [],
    this.jadwalList = const [],
    this.selectedKelasId,
    this.pertemuanList = const [],
    this.selectedPertemuan,
  });

  AdminState copyWith({
    AdminStatus? status,
    String? message,
    List<AdminJadwalModel>? allJadwalList,
    List<JadwalModel>? jadwalList,
    int? selectedKelasId,
    List<AdminPertemuanModel>? pertemuanList,
    AdminPertemuanModel? selectedPertemuan,
  }) {
    return AdminState(
      status: status ?? this.status,
      message: message ?? this.message,
      allJadwalList: allJadwalList ?? this.allJadwalList,
      jadwalList: jadwalList ?? this.jadwalList,
      selectedKelasId: selectedKelasId ?? this.selectedKelasId,
      pertemuanList: pertemuanList ?? this.pertemuanList,
      selectedPertemuan: selectedPertemuan ?? this.selectedPertemuan,
    );
  }

  @override
  List<Object?> get props => [
        status,
        message,
        allJadwalList,
        jadwalList,
        selectedKelasId,
        pertemuanList,
        selectedPertemuan,
      ];
}
