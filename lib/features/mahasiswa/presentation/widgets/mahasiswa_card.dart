import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/mahasiswa_model.dart';

class MahasiswaCard extends StatelessWidget {
  final MahasiswaModel mahasiswa;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const MahasiswaCard({
    required this.mahasiswa,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Aktif':
        return Colors.green;
      case 'Cuti':
        return Colors.orange;
      case 'Lulus':
        return Colors.blue;
      case 'DO':
      case 'Mengundurkan Diri':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        leading: CircleAvatar(
          backgroundColor: _getStatusColor(mahasiswa.statusMahasiswa)
              .withOpacity(0.1),
          child: Icon(
            Icons.school,
            color: _getStatusColor(mahasiswa.statusMahasiswa),
          ),
        ),
        title: Text(
          mahasiswa.namaMahasiswa,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('NIM: ${mahasiswa.nim}'),
            Text('Angkatan: ${mahasiswa.angkatan}'),
            if (mahasiswa.namaProdi != null)
              Text('Prodi: ${mahasiswa.namaProdi}'),
            Text(
              'Status: ${mahasiswa.statusMahasiswa}',
              style: TextStyle(
                color: _getStatusColor(mahasiswa.statusMahasiswa),
                fontWeight: FontWeight.w500,
              ),
            ),
            if (mahasiswa.ipkKumulatif != null)
              Text('IPK: ${mahasiswa.ipkKumulatif!.toStringAsFixed(2)}'),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit, size: 20),
                  SizedBox(width: 8),
                  Text('Edit'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, size: 20, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Hapus', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
          onSelected: (value) {
            if (value == 'edit') {
              onEdit();
            } else if (value == 'delete') {
              onDelete();
            }
          },
        ),
      ),
    );
  }
}
