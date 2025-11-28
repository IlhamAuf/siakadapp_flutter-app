import 'package:equatable/equatable.dart';

class Absensi extends Equatable {
  final int krsId;
  final int pertemuanKe;
  final double latitude;
  final double longitude;
  final String fotoUrl;

  const Absensi({
    required this.krsId,
    required this.pertemuanKe,
    required this.latitude,
    required this.longitude,
    required this.fotoUrl,
  });

  @override
  List<Object?> get props => [
        krsId,
        pertemuanKe,
        latitude,
        longitude,
        fotoUrl,
      ];
}
