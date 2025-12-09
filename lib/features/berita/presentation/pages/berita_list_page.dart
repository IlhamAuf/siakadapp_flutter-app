import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../bloc/berita_bloc.dart';
import '../widgets/berita_card.dart';

class BeritaListPage extends StatelessWidget {
  const BeritaListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<BeritaBloc>()..add(const LoadBeritaList()),
      child: const BeritaListView(),
    );
  }
}

class BeritaListView extends StatefulWidget {
  const BeritaListView({super.key});

  @override
  State<BeritaListView> createState() => _BeritaListViewState();
}

class _BeritaListViewState extends State<BeritaListView> {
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
      context.read<BeritaBloc>().add(LoadBeritaList(query: query));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Berita'),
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
                hintText: 'Cari Berita...',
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
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await context.push('/dashboard/berita/create');
          if (mounted) {
            context.read<BeritaBloc>().add(const LoadBeritaList());
          }
        },
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<BeritaBloc, BeritaState>(
        builder: (context, state) {
          if (state.status == BeritaStatus.loading) {
            return const AppLoading(message: 'Memuat berita...');
          }

          if (state.status == BeritaStatus.failure) {
            return AppErrorWidget(
              message: state.message ?? 'Terjadi kesalahan',
              onRetry: () => context.read<BeritaBloc>().add(const LoadBeritaList()),
            );
          }

          if (state.beritaList.isEmpty) {
            return const AppEmptyState(
              message: 'Belum ada berita',
              icon: Icons.newspaper,
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<BeritaBloc>().add(LoadBeritaList(query: _searchController.text));
            },
            child: ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: state.beritaList.length,
              itemBuilder: (context, index) {
                final berita = state.beritaList[index];
                return BeritaCard(
                  berita: berita,
                  onTap: () {
                    context.push('/dashboard/berita/detail/${berita.id}', extra: berita);
                  },
                  onEdit: () async {
                    await context.push('/dashboard/berita/edit/${berita.id}', extra: berita);
                    if (mounted) {
                      context.read<BeritaBloc>().add(const LoadBeritaList());
                    }
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
