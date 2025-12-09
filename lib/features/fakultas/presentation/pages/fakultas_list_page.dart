import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../data/repositories/fakultas_repository_impl.dart';
import '../bloc/fakultas_bloc.dart';
import '../widgets/fakultas_card.dart';
import 'fakultas_form_page.dart';

class FakultasListPage extends StatelessWidget {
  const FakultasListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FakultasBloc(
        repository: FakultasRepositoryImpl(
          remoteDataSource: getIt(),
        ),
      )..add(LoadFakultasList()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),
        appBar: AppBar(
          title: const Text(AppStrings.fakultasList),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF10B981), Color(0xFF059669)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        body: BlocConsumer<FakultasBloc, FakultasState>(
          listener: (context, state) {
            if (state is FakultasOperationSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state is FakultasError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is FakultasLoading) {
              return const AppLoading(message: 'Memuat data fakultas...');
            }

            if (state is FakultasError) {
              return AppErrorWidget(
                message: state.message,
                onRetry: () {
                  context.read<FakultasBloc>().add(LoadFakultasList());
                },
              );
            }

            if (state is FakultasLoaded) {
              if (state.fakultasList.isEmpty) {
                return const AppEmptyState(
                  message: 'Belum ada data fakultas',
                  icon: Icons.business_outlined,
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<FakultasBloc>().add(LoadFakultasList());
                },
                child: ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: state.fakultasList.length,
                  itemBuilder: (context, index) {
                    final fakultas = state.fakultasList[index];
                    return FakultasCard(
                      fakultas: fakultas,
                      onEdit: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<FakultasBloc>(),
                              child: FakultasFormPage(fakultas: fakultas),
                            ),
                          ),
                        );
                      },
                      onDelete: () {
                        _showDeleteConfirmation(context, fakultas.fakultasId);
                      },
                    );
                  },
                ),
              );
            }

            return const SizedBox();
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<FakultasBloc>(),
                  child: const FakultasFormPage(),
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(AppStrings.deleteFakultas),
        content: const Text('Apakah Anda yakin ingin menghapus fakultas ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<FakultasBloc>().add(DeleteFakultas(id));
            },
            child: const Text(
              AppStrings.delete,
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
