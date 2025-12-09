import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../../program_studi/data/repositories/program_studi_repository_impl.dart';
import '../../data/repositories/dosen_repository_impl.dart';
import '../bloc/dosen_bloc.dart';
import '../widgets/dosen_card.dart';
import 'dosen_form_page.dart';

class DosenListPage extends StatelessWidget {
  const DosenListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DosenBloc(
        repository: DosenRepositoryImpl(remoteDataSource: getIt()),
        prodiRepository: ProgramStudiRepositoryImpl(remoteDataSource: getIt()),
      )..add(const LoadDosenList()),
      child: const DosenListView(),
    );
  }
}

class DosenListView extends StatefulWidget {
  const DosenListView({super.key});

  @override
  State<DosenListView> createState() => _DosenListViewState();
}

class _DosenListViewState extends State<DosenListView> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<DosenBloc>().add(LoadDosenList(query: query));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Daftar Dosen'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF10B981), Color(0xFF059669)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60.h),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari Dosen...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: _onSearchChanged,
            ),
          ),
        ),
      ),
      body: BlocConsumer<DosenBloc, DosenState>(
        listener: (context, state) {
          if (state.status == DosenStatus.success && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state.status == DosenStatus.failure && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.status == DosenStatus.loading && state.dosenList.isEmpty) {
            return const AppLoading(message: 'Memuat data dosen...');
          }

          if (state.status == DosenStatus.failure && state.dosenList.isEmpty) {
            return AppErrorWidget(
              message: state.message ?? 'Terjadi kesalahan',
              onRetry: () => context.read<DosenBloc>().add(const LoadDosenList()),
            );
          }

          if (state.dosenList.isEmpty) {
            return const AppEmptyState(
              message: 'Belum ada data dosen',
              icon: Icons.person_outlined,
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<DosenBloc>().add(LoadDosenList(query: _searchController.text));
            },
            child: ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: state.dosenList.length,
              itemBuilder: (context, index) {
                final dosen = state.dosenList[index];
                return DosenCard(
                  dosen: dosen,
                  onEdit: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: context.read<DosenBloc>(),
                          child: DosenFormPage(dosen: dosen),
                        ),
                      ),
                    );
                  },
                  onDelete: () =>
                      _showDeleteConfirmation(context, dosen.dosenId),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<DosenBloc>(),
                child: const DosenFormPage(),
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Dosen'),
        content: const Text('Apakah Anda yakin ingin menghapus dosen ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<DosenBloc>().add(DeleteDosen(id));
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
