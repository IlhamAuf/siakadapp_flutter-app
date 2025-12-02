import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenPerwalianPage extends StatelessWidget {
  const DosenPerwalianPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadAllKrs()),
      child: const _DosenPerwalianView(),
    );
  }
}

class _DosenPerwalianView extends StatefulWidget {
  const _DosenPerwalianView();

  @override
  State<_DosenPerwalianView> createState() => _DosenPerwalianViewState();
}

class _DosenPerwalianViewState extends State<_DosenPerwalianView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perwalian & KRS'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dosen'),
        ),
      ),
      body: BlocConsumer<DosenPortalBloc, DosenState>(
        listener: (context, state) {
          if (state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message!)),
            );
          }
        },
        builder: (context, state) {
          final krsList = state.krsList;

          if (state.status == DosenStatus.loading && krsList.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (krsList.isEmpty) {
            return const Center(child: Text('Belum ada pengajuan KRS'));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16.w),
            itemCount: krsList.length,
            itemBuilder: (context, index) {
              final krs = krsList[index];
              return Card(
                margin: EdgeInsets.only(bottom: 16.h),
                child: ListTile(
                  title: Text(
                    'Mahasiswa ID: ${krs.mahasiswaId}', // Idealnya nama mahasiswa, tapi KrsModel mungkin cuma ID
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tahun Akademik: ${krs.tahunAkademikId}'),
                      Text('Status: ${krs.statusPersetujuan}'),
                      if (krs.catatan != null)
                        Text('Catatan: ${krs.catatan}'),
                    ],
                  ),
                  trailing: krs.statusPersetujuan == 'Diajukan' // Assuming 'Diajukan' status exists
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.check, color: Colors.green),
                              onPressed: () => _showApprovalDialog(context, krs.krsId, true),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.red),
                              onPressed: () => _showApprovalDialog(context, krs.krsId, false),
                            ),
                          ],
                        )
                      : Text(krs.statusPersetujuan, style: TextStyle(color: krs.statusPersetujuan == 'Disetujui' ? Colors.green : Colors.red)),
                  onTap: () {
                    // Show detail
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showApprovalDialog(BuildContext context, int krsId, bool approve) {
    final catatanController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(approve ? 'Setujui KRS' : 'Tolak KRS'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Apakah Anda yakin ingin ${approve ? 'menyetujui' : 'menolak'} KRS ini?'),
              SizedBox(height: 16.h),
              AppTextField(
                controller: catatanController,
                label: 'Catatan (Opsional)',
                maxLines: 3,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: approve ? Colors.green : Colors.red,
              ),
              onPressed: () {
                context.read<DosenPortalBloc>().add(ApproveKrs(
                  krsId: krsId,
                  disetujui: approve,
                  catatan: catatanController.text,
                ));
                Navigator.pop(dialogContext);
              },
              child: Text(approve ? 'Setujui' : 'Tolak'),
            ),
          ],
        );
      },
    );
  }
}
