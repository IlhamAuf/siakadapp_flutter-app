import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/kurikulum_model.dart';

class KurikulumCard extends StatelessWidget {
  final KurikulumModel kurikulum;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const KurikulumCard({
    required this.kurikulum,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        leading: CircleAvatar(
          backgroundColor: kurikulum.statusKurikulum
              ? Colors.green.withOpacity(0.1)
              : Colors.grey.withOpacity(0.1),
          child: Icon(
            Icons.book,
            color: kurikulum.statusKurikulum ? Colors.green : Colors.grey,
          ),
        ),
        title: Text(
          kurikulum.namaKurikulum,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kode: ${kurikulum.kodeKurikulum}'),
            if (kurikulum.namaProdi != null)
              Text('Prodi: ${kurikulum.namaProdi}'),
            Text('Tahun Mulai: ${kurikulum.tahunMulai}'),
            Text(
              'Status: ${kurikulum.statusKurikulum ? "Aktif" : "Tidak Aktif"}',
              style: TextStyle(
                color: kurikulum.statusKurikulum ? Colors.green : Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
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
