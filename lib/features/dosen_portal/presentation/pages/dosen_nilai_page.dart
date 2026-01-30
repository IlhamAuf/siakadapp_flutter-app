import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../bloc/dosen_bloc.dart';
import '../bloc/dosen_event.dart';
import '../bloc/dosen_state.dart';
import '../bloc/dosen_state.dart';
import '../../../nilai/presentation/bloc/dosen_nilai_bloc.dart';
import '../../../nilai/data/models/grading_policy_model.dart';
class DosenNilaiPage extends StatelessWidget {
  const DosenNilaiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DosenPortalBloc>()..add(LoadDosenKelas()),
      child: const _DosenNilaiView(),
    );
  }
}

class _DosenNilaiView extends StatelessWidget {
  const _DosenNilaiView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text('Input Nilai'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/dosen'),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: BlocBuilder<DosenPortalBloc, DosenState>(
        builder: (context, state) {
          if (state.status == DosenStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == DosenStatus.failure) {
            return Center(child: Text(state.message ?? 'Terjadi kesalahan'));
          }

          if (state.dosenKelas.isEmpty) {
            return const Center(child: Text('Belum ada kelas yang diampu'));
          }

          return ListView.builder(
            padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.w, bottom: 100.w),
            itemCount: state.dosenKelas.length,
            itemBuilder: (context, index) {
              final kelas = state.dosenKelas[index];
              return Card(
                margin: EdgeInsets.only(bottom: 16.h),
                child: ListTile(
                  title: Text(
                    kelas.namaKelas,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
                  ),
                  subtitle: Text('${kelas.mataKuliah?.namaMk ?? '-'} (${kelas.kodeKelas})'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Input Nilai Akademik (UTS/UAS/Akhir)
                      ElevatedButton.icon(
                        onPressed: () {
                          context.go(
                            '/dosen/input-nilai/${kelas.kelasId}',
                            extra: {
                              'namaKelas': kelas.namaKelas,
                              'namaMataKuliah': kelas.mataKuliah?.namaMk ?? '',
                            },
                          );
                        },
                        icon: const Icon(Icons.edit_note, size: 18),
                        label: const Text('Nilai'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF667eea),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          elevation: 2,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      // Pengaturan Bobot Nilai (Replacing old assignment button)
                      Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
                          ),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFF59E0B).withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.settings, color: Colors.white), // Changed icon to settings
                          tooltip: 'Bobot Nilai',
                          onPressed: () {
                            _showGradingPolicyDialog(context, kelas.kelasId);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showGradingPolicyDialog(BuildContext context, int kelasId) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return BlocProvider(
          create: (_) => getIt<DosenNilaiBloc>()..add(LoadGradingPolicy(kelasId)),
          child: BlocConsumer<DosenNilaiBloc, DosenNilaiState>(
            listener: (context, state) {
              if (state is GradingPolicyState && state.message != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message!), backgroundColor: Colors.green),
                );
                Navigator.of(dialogContext).pop();
              } else if (state is DosenNilaiError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message), backgroundColor: Colors.red),
                );
              }
            },
            builder: (context, state) {
              if (state is DosenNilaiLoading) {
                return const AlertDialog(
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text('Memuat pengaturan...'),
                    ],
                  ),
                );
              }
              
              if (state is GradingPolicyState) {
                return _GradingPolicyForm(
                  policy: state.policy, 
                  kelasId: kelasId,
                );
              }

              if (state is DosenNilaiError) {
                 return AlertDialog(
                  title: const Text('Error'),
                  content: Text(state.message),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: const Text('Tutup'),
                    ),
                  ],
                );
              }

              return const SizedBox();
            },
          ),
        );
      },
    );
  }
}

class _GradingPolicyForm extends StatefulWidget {
  final GradingPolicyModel policy;
  final int kelasId;

  const _GradingPolicyForm({required this.policy, required this.kelasId});

  @override
  State<_GradingPolicyForm> createState() => _GradingPolicyFormState();
}

class _GradingPolicyFormState extends State<_GradingPolicyForm> {
  late TextEditingController _tugasCtrl;
  late TextEditingController _utsCtrl;
  late TextEditingController _uasCtrl;
  late TextEditingController _presensiCtrl;
  late TextEditingController _sakitCtrl;
  late TextEditingController _izinCtrl;
  late TextEditingController _alphaCtrl;

  @override
  void initState() {
    super.initState();
    _tugasCtrl = TextEditingController(text: widget.policy.komponenNilai.tugas.toString());
    _utsCtrl = TextEditingController(text: widget.policy.komponenNilai.uts.toString());
    _uasCtrl = TextEditingController(text: widget.policy.komponenNilai.uas.toString());
    _presensiCtrl = TextEditingController(text: widget.policy.komponenNilai.presensi.toString());
    
    _sakitCtrl = TextEditingController(text: widget.policy.aturanPresensi.sakitVal.toString());
    _izinCtrl = TextEditingController(text: widget.policy.aturanPresensi.izinVal.toString());
    _alphaCtrl = TextEditingController(text: widget.policy.aturanPresensi.alphaVal.toString());
  }

  @override
  void dispose() {
    _tugasCtrl.dispose();
    _utsCtrl.dispose();
    _uasCtrl.dispose();
    _presensiCtrl.dispose();
    _sakitCtrl.dispose();
    _izinCtrl.dispose();
    _alphaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Pengaturan Bobot Nilai'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Komponen Nilai (%)', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _buildField('Tugas', _tugasCtrl)),
                const SizedBox(width: 8),
                Expanded(child: _buildField('UTS', _utsCtrl)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _buildField('UAS', _uasCtrl)),
                const SizedBox(width: 8),
                Expanded(child: _buildField('Presensi', _presensiCtrl)),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Divider(),
            ),
            const Text('Aturan Presensi (%)', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _buildField('Sakit', _sakitCtrl)),
                const SizedBox(width: 8),
                Expanded(child: _buildField('Izin', _izinCtrl)),
                const SizedBox(width: 8),
                Expanded(child: _buildField('Alpha', _alphaCtrl)),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Simpan'),
        ),
      ],
    );
  }

  Widget _buildField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12)),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            isDense: true,
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }

  void _submit() {
    final t = double.tryParse(_tugasCtrl.text) ?? 0;
    final uts = double.tryParse(_utsCtrl.text) ?? 0;
    final uas = double.tryParse(_uasCtrl.text) ?? 0;
    final p = double.tryParse(_presensiCtrl.text) ?? 0;

    final total = t + uts + uas + p;

    if ((total - 100).abs() > 0.01) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Total bobot harus 100% (saat ini: $total%)')),
      );
      return;
    }

    final s = int.tryParse(_sakitCtrl.text) ?? 0;
    final i = int.tryParse(_izinCtrl.text) ?? 0;
    final a = int.tryParse(_alphaCtrl.text) ?? 0;

    final newPolicy = GradingPolicyModel(
      kelasId: widget.kelasId,
      komponenNilai: KomponenNilai(tugas: t, uts: uts, uas: uas, presensi: p),
      aturanPresensi: AturanPresensi(sakitVal: s, izinVal: i, alphaVal: a),
    );

    context.read<DosenNilaiBloc>().add(UpdateGradingPolicy(
      kelasId: widget.kelasId,
      policy: newPolicy,
    ));
  }
}

