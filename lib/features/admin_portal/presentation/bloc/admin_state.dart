import 'package:equatable/equatable.dart';
import '../../../jadwal/data/models/jadwal_model.dart';
import '../../data/models/admin_pertemuan_model.dart';
import '../../data/models/admin_jadwal_model.dart';
import '../../data/models/ruangan_model.dart';
import '../../data/models/ruangan_detail_model.dart';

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

  // Ruangan
  final List<RuanganModel> ruanganList;
  final List<RuanganDetailModel> allRuanganList;

  const AdminState({
    this.status = AdminStatus.initial,
    this.message,
    this.allJadwalList = const [],
    this.jadwalList = const [],
    this.selectedKelasId,
    this.pertemuanList = const [],
    this.selectedPertemuan,
    this.ruanganList = const [],
    this.allRuanganList = const [],
  });

  AdminState copyWith({
    AdminStatus? status,
    String? message,
    bool clearMessage = false,
    List<AdminJadwalModel>? allJadwalList,
    List<JadwalModel>? jadwalList,
    int? selectedKelasId,
    List<AdminPertemuanModel>? pertemuanList,
    AdminPertemuanModel? selectedPertemuan,
    List<RuanganModel>? ruanganList,
    List<RuanganDetailModel>? allRuanganList,
  }) {
    return AdminState(
      status: status ?? this.status,
      message: clearMessage ? null : (message ?? this.message),
      allJadwalList: allJadwalList ?? this.allJadwalList,
      jadwalList: jadwalList ?? this.jadwalList,
      selectedKelasId: selectedKelasId ?? this.selectedKelasId,
      pertemuanList: pertemuanList ?? this.pertemuanList,
      selectedPertemuan: selectedPertemuan ?? this.selectedPertemuan,
      ruanganList: ruanganList ?? this.ruanganList,
      allRuanganList: allRuanganList ?? this.allRuanganList,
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
        ruanganList,
        allRuanganList,
      ];
}
