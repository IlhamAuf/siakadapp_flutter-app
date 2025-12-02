import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenNilaiTugasPage extends StatelessWidget {
  final int kelasId;

  const DosenNilaiTugasPage({super.key, required this.kelasId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadTugasKelas(kelasId)),
      child: _DosenNilaiTugasView(kelasId: kelasId),
    );
  }
}

class _DosenNilaiTugasView extends StatefulWidget {
  final int kelasId;
  const _DosenNilaiTugasView({required this.kelasId});

  @override
  State<_DosenNilaiTugasView> createState() => _DosenNilaiTugasViewState();
}

class _DosenNilaiTugasViewState extends State<_DosenNilaiTugasView> {
  @override
  void initState() {
    super.initState();
    // Event loaded in create
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Tugas - Kelas ${widget.kelasId}'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dosen/nilai'),
        ),
      ),
      body: BlocBuilder<DosenPortalBloc, DosenState>(
        builder: (context, state) {
          final tugasList = state.tugasMap[widget.kelasId];

          if (tugasList == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (tugasList.isEmpty) {
            return const Center(child: Text('Belum ada tugas'));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16.w),
            itemCount: tugasList.length,
            itemBuilder: (context, index) {
              final tugas = tugasList[index];
              return Card(
                margin: EdgeInsets.only(bottom: 16.h),
                child: ListTile(
                  title: Text(
                    tugas.judul,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Jenis: ${tugas.jenis}'),
                      Text('Deadline: ${tugas.deadline}'),
                    ],
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    // Navigate to grading page for this assignment
                    context.go('/dosen/nilai/${widget.kelasId}/${tugas.tugasId}');
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
