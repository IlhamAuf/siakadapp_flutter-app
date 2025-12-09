import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../../kurikulum/data/repositories/kurikulum_repository_impl.dart';
import '../../data/repositories/mata_kuliah_repository_impl.dart';
import '../bloc/mata_kuliah_bloc.dart';
import '../widgets/mata_kuliah_card.dart';
import 'mata_kuliah_form_page.dart';

class MataKuliahListPage extends StatelessWidget {
  const MataKuliahListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MataKuliahBloc(
        repository: MataKuliahRepositoryImpl(remoteDataSource: getIt()),
        kurikulumRepository: KurikulumRepositoryImpl(remoteDataSource: getIt()),
      )..add(const LoadMataKuliahList()),
      child: const MataKuliahListView(),
    );
  }
}

class MataKuliahListView extends StatefulWidget {
  const MataKuliahListView({super.key});

  @override
  State<MataKuliahListView> createState() => _MataKuliahListViewState();
}

class _MataKuliahListViewState extends State<MataKuliahListView> {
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
      context.read<MataKuliahBloc>().add(LoadMataKuliahList(query: query));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Daftar Mata Kuliah'),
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
                hintText: 'Cari Mata Kuliah...',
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
      body: BlocConsumer<MataKuliahBloc, MataKuliahState>(
        listener: (context, state) {
          if (state.status == MataKuliahStatus.success && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state.status == MataKuliahStatus.failure && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.status == MataKuliahStatus.loading && state.mataKuliahList.isEmpty) {
            return const AppLoading(message: 'Memuat data mata kuliah...');
          }

          if (state.status == MataKuliahStatus.failure && state.mataKuliahList.isEmpty) {
            return AppErrorWidget(
              message: state.message ?? 'Terjadi kesalahan',
              onRetry: () =>
                  context.read<MataKuliahBloc>().add(const LoadMataKuliahList()),
            );
          }

          if (state.mataKuliahList.isEmpty) {
            return const AppEmptyState(
              message: 'Belum ada data mata kuliah',
              icon: Icons.menu_book_outlined,
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<MataKuliahBloc>().add(LoadMataKuliahList(query: _searchController.text));
            },
            child: ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: state.mataKuliahList.length,
              itemBuilder: (context, index) {
                final mataKuliah = state.mataKuliahList[index];
                return MataKuliahCard(
                  mataKuliah: mataKuliah,
                  onEdit: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: context.read<MataKuliahBloc>(),
                          child: MataKuliahFormPage(mataKuliah: mataKuliah),
                        ),
                      ),
                    );
                  },
                  onDelete: () => _showDeleteConfirmation(
                    context,
                    mataKuliah.matakuliahId,
                  ),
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
                value: context.read<MataKuliahBloc>(),
                child: const MataKuliahFormPage(),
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
        title: const Text('Hapus Mata Kuliah'),
        content:
            const Text('Apakah Anda yakin ingin menghapus mata kuliah ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<MataKuliahBloc>().add(DeleteMataKuliah(id));
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
