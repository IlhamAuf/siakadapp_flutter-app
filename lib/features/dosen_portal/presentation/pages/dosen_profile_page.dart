import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';

class DosenProfilePage extends StatelessWidget {
  const DosenProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadDosenProfile()),
      child: const _DosenProfileView(),
    );
  }
}

class _DosenProfileView extends StatefulWidget {
  const _DosenProfileView();

  @override
  State<_DosenProfileView> createState() => _DosenProfileViewState();
}

class _DosenProfileViewState extends State<_DosenProfileView> {
  @override
  void initState() {
    super.initState();
    // Event loaded in create
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Dosen'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dosen'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit Profil',
            onPressed: () {
              final profile = context.read<DosenPortalBloc>().state.dosenProfile;
              if (profile != null) {
                _showEditProfileDialog(context, profile);
              }
            },
          ),
        ],
      ),
      body: BlocConsumer<DosenPortalBloc, DosenState>(
        listener: (context, state) {
          if (state.message != null) {
            final isError = state.status == DosenStatus.failure;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: isError ? Colors.red : Colors.green,
              ),
            );
          }
        },
        builder: (context, state) {
          final profile = state.dosenProfile;

          if (profile == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50.r,
                  backgroundColor: Colors.blue.shade100,
                  child: Text(
                    profile.namaDosen.isNotEmpty ? profile.namaDosen[0] : 'D',
                    style: TextStyle(fontSize: 40.sp, fontWeight: FontWeight.bold, color: Colors.blue),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  profile.namaDosen,
                  style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                Text(
                  'NIDN: ${profile.nidn}',
                  style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                ),
                SizedBox(height: 24.h),
                _buildInfoCard('Email', profile.email ?? '-', Icons.email),
                _buildInfoCard('No. Telepon', profile.noTelp ?? '-', Icons.phone),
                _buildInfoCard('Program Studi', profile.namaProdi ?? '-', Icons.school),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, profile) {
    final emailController = TextEditingController(text: profile.email ?? '');
    final noTelpController = TextEditingController(text: profile.noTelp ?? '');

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Profil'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16.h),
              TextField(
                controller: noTelpController,
                decoration: const InputDecoration(
                  labelText: 'No. Telepon',
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 8.h),
              Text(
                'Catatan: Nama dan NIDN tidak dapat diubah',
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              // Dispatch update event
              context.read<DosenPortalBloc>().add(UpdateDosenProfile(
                email: emailController.text.trim(),
                noTelp: noTelpController.text.trim(),
              ));
              Navigator.pop(dialogContext);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String value, IconData icon) {
    return Card(
      margin: EdgeInsets.only(bottom: 16.h),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title, style: TextStyle(fontSize: 14.sp, color: Colors.grey)),
        subtitle: Text(value, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
