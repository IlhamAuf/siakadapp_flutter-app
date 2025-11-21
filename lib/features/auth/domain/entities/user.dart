import 'package:equatable/equatable.dart';

/// User entity (domain layer)
class User extends Equatable {
  final int penggunaId;
  final String username;
  final String role;
  final int? mahasiswaId;
  final int? dosenId;

  const User({
    required this.penggunaId,
    required this.username,
    required this.role,
    this.mahasiswaId,
    this.dosenId,
  });

  bool get isAdmin => role == 'admin';
  bool get isDosen => role == 'dosen';
  bool get isMahasiswa => role == 'mahasiswa';

  @override
  List<Object?> get props => [
        penggunaId,
        username,
        role,
        mahasiswaId,
        dosenId,
      ];
}
