import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../../dosen/data/repositories/dosen_repository_impl.dart';
import '../../../program_studi/data/repositories/program_studi_repository_impl.dart';
import '../../data/repositories/mahasiswa_repository_impl.dart';
import '../bloc/mahasiswa_bloc.dart';
import '../widgets/mahasiswa_card.dart';
import 'mahasiswa_form_page.dart';

class MahasiswaListPage extends StatelessWidget {
  const MahasiswaListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MahasiswaBloc>()..add(const LoadMahasiswaList()),
      child: const MahasiswaListView(),
    );
  }
}

class MahasiswaListView extends StatefulWidget {
  const MahasiswaListView({super.key});

  @override
  State<MahasiswaListView> createState() => _MahasiswaListViewState();
}

class _MahasiswaListViewState extends State<MahasiswaListView> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      final bloc = context.read<MahasiswaBloc>();
      if (!bloc.state.hasReachedMax && bloc.state.status != MahasiswaStatus.loading) {
        bloc.add(LoadMahasiswaList(page: bloc.state.currentPage + 1, query: _searchController.text));
      }
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<MahasiswaBloc>().add(LoadMahasiswaList(page: 1, query: query));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Daftar Mahasiswa'),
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
                hintText: 'Cari Mahasiswa...',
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
      body: BlocConsumer<MahasiswaBloc, MahasiswaState>(
        listener: (context, state) {
          if (state.status == MahasiswaStatus.failure && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.status == MahasiswaStatus.loading && state.mahasiswaList.isEmpty) {
            return const AppLoading(message: 'Memuat data mahasiswa...');
          }

          if (state.status == MahasiswaStatus.failure && state.mahasiswaList.isEmpty) {
            return AppErrorWidget(
              message: state.message ?? 'Terjadi kesalahan',
              onRetry: () => context.read<MahasiswaBloc>().add(const LoadMahasiswaList()),
            );
          }

          if (state.mahasiswaList.isEmpty) {
            return const AppEmptyState(
              message: 'Belum ada data mahasiswa',
              icon: Icons.school_outlined,
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<MahasiswaBloc>().add(LoadMahasiswaList(page: 1, query: _searchController.text));
            },
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(16.w),
              itemCount: state.hasReachedMax
                  ? state.mahasiswaList.length
                  : state.mahasiswaList.length + 1,
              itemBuilder: (context, index) {
                if (index >= state.mahasiswaList.length) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }
                final mahasiswa = state.mahasiswaList[index];
                return MahasiswaCard(
                  mahasiswa: mahasiswa,
                  onEdit: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: context.read<MahasiswaBloc>(),
                          child: MahasiswaFormPage(mahasiswa: mahasiswa),
                        ),
                      ),
                    );
                  },
                  onDelete: () => _showDeleteConfirmation(
                    context,
                    mahasiswa.mahasiswaId,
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
                value: context.read<MahasiswaBloc>(),
                child: const MahasiswaFormPage(),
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
        title: const Text('Hapus Mahasiswa'),
        content: const Text('Apakah Anda yakin ingin menghapus mahasiswa ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<MahasiswaBloc>().add(DeleteMahasiswa(id));
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
