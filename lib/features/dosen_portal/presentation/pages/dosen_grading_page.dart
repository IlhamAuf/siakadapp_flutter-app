import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenGradingPage extends StatelessWidget {
  final int kelasId;
  final int tugasId;

  const DosenGradingPage({
    super.key,
    required this.kelasId,
    required this.tugasId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadSubmissionsTugas(tugasId)),
      child: _DosenGradingView(kelasId: kelasId, tugasId: tugasId),
    );
  }
}

class _DosenGradingView extends StatefulWidget {
  final int kelasId;
  final int tugasId;

  const _DosenGradingView({
    required this.kelasId,
    required this.tugasId,
  });

  @override
  State<_DosenGradingView> createState() => _DosenGradingViewState();
}

class _DosenGradingViewState extends State<_DosenGradingView> {
  @override
  void initState() {
    super.initState();
    // Event loaded in create
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Penilaian Tugas ${widget.tugasId}'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dosen/nilai/${widget.kelasId}'),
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
          final submissions = state.submissionMap[widget.tugasId];

          if (submissions == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (submissions.isEmpty) {
            return const Center(child: Text('Belum ada pengumpulan tugas'));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16.w),
            itemCount: submissions.length,
            itemBuilder: (context, index) {
              final submission = submissions[index];
              return Card(
                margin: EdgeInsets.only(bottom: 16.h),
                child: ListTile(
                  title: Text(
                    submission.namaMahasiswa,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('NIM: ${submission.nim}'),
                      Text('Tanggal: ${submission.tanggalPengumpulan}'),
                      Text('Status: ${submission.statusPenilaian}'),
                      if (submission.nilai != null)
                        Text('Nilai: ${submission.nilai}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _showGradingDialog(context, submission.submissionId, submission.nilai, submission.komentarDosen),
                  ),
                  onTap: () {
                    // Open file or details
                    // For now, just show grading dialog
                    _showGradingDialog(context, submission.submissionId, submission.nilai, submission.komentarDosen);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showGradingDialog(BuildContext context, int submissionId, double? currentNilai, String? currentKomentar) {
    final nilaiController = TextEditingController(text: currentNilai?.toString() ?? '');
    final komentarController = TextEditingController(text: currentKomentar ?? '');

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Input Nilai'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(
                controller: nilaiController,
                label: 'Nilai (0-100)',
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 16.h),
              AppTextField(
                controller: komentarController,
                label: 'Komentar',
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
              onPressed: () {
                final nilai = double.tryParse(nilaiController.text);
                if (nilai == null || nilai < 0 || nilai > 100) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Nilai tidak valid')),
                  );
                  return;
                }

                context.read<DosenPortalBloc>().add(GradeSubmissionTugas(
                  submissionId: submissionId,
                  nilai: nilai,
                  komentar: komentarController.text,
                  tugasId: widget.tugasId,
                ));
                Navigator.pop(dialogContext);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }
}
