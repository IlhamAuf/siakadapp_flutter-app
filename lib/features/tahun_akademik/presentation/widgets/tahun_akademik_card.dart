import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/tahun_akademik_model.dart';

class TahunAkademikCard extends StatelessWidget {
  final TahunAkademikModel tahunAkademik;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TahunAkademikCard({
    required this.tahunAkademik,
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
          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
          child: Icon(Icons.calendar_today,
              color: Theme.of(context).primaryColor),
        ),
        title: Text(
          tahunAkademik.namaTahun,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kode: ${tahunAkademik.kodeTahun}'),
            Text('Semester: ${tahunAkademik.semester}'),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  tahunAkademik.isKrsOpen ? Icons.check_circle : Icons.cancel,
                  size: 16,
                  color: tahunAkademik.isKrsOpen ? Colors.green : Colors.red,
                ),
                SizedBox(width: 4),
                Text('KRS: ${tahunAkademik.isKrsOpen ? "Buka" : "Ditutup"}'),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  tahunAkademik.isPenilaianOpen ? Icons.check_circle : Icons.cancel,
                  size: 16,
                  color: tahunAkademik.isPenilaianOpen ? Colors.green : Colors.red,
                ),
                SizedBox(width: 4),
                Text('Penilaian: ${tahunAkademik.isPenilaianOpen ? "Buka" : "Ditutup"}'),
              ],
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
