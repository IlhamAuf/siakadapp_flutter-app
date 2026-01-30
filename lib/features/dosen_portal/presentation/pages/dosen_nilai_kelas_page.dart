import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../nilai/domain/repositories/nilai_repository.dart';
import '../../../nilai/domain/repositories/nilai_repository.dart';
import '../../../nilai/presentation/bloc/dosen_nilai_bloc.dart';
import '../../../nilai/data/models/grading_policy_model.dart';

class DosenNilaiKelasPage extends StatefulWidget {
  final int kelasId;
  final String namaKelas;
  final String namaMataKuliah;

  const DosenNilaiKelasPage({
    Key? key,
    required this.kelasId,
    required this.namaKelas,
    required this.namaMataKuliah,
  }) : super(key: key);

  @override
  State<DosenNilaiKelasPage> createState() => _DosenNilaiKelasPageState();
}

class _DosenNilaiKelasPageState extends State<DosenNilaiKelasPage> {
  final Map<int, TextEditingController> _tugasControllers = {};
  final Map<int, TextEditingController> _utsControllers = {};
  final Map<int, TextEditingController> _uasControllers = {};
  final List<NilaiInputData> _pendingChanges = [];

  @override
  void dispose() {
    _tugasControllers.values.forEach((c) => c.dispose());
    _utsControllers.values.forEach((c) => c.dispose());
    _uasControllers.values.forEach((c) => c.dispose());
    super.dispose();
  }

  void _saveAllChanges(BuildContext context) {
    if (_pendingChanges.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak ada perubahan untuk disimpan')),
      );
      return;
    }

    context.read<DosenNilaiBloc>().add(BulkInputNilai(_pendingChanges));
  }

  void _markAsDirty(int krsId, double? tugas, double? uts, double? uas) {
    _pendingChanges.removeWhere((data) => data.krsId == krsId);
    _pendingChanges.add(NilaiInputData(
      krsId: krsId,
      nilaiTugas: tugas,
      nilaiUts: uts,
      nilaiUas: uas,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DosenNilaiBloc>()
        ..add(LoadNilaiKelas(widget.kelasId)),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Input Nilai',
                  style: const TextStyle(fontSize: 18)),
              Text('${widget.namaKelas} - ${widget.namaMataKuliah}',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal)),
            ],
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
          actions: [

            BlocBuilder<DosenNilaiBloc, DosenNilaiState>(
              builder: (context, state) {
                return TextButton.icon(
                  onPressed: _pendingChanges.isEmpty
                      ? null
                      : () => _saveAllChanges(context),
                  icon: const Icon(Icons.save, color: Colors.white),
                  label: Text(
                    'Simpan (${_pendingChanges.length})',
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              },
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: BlocConsumer<DosenNilaiBloc, DosenNilaiState>(
          listener: (context, state) {
            if (state is DosenNilaiSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.green),
              );
              _pendingChanges.clear();
              context.read<DosenNilaiBloc>().add(LoadNilaiKelas(widget.kelasId));
            } else if (state is DosenNilaiBulkSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: state.failedCount > 0 ? Colors.orange : Colors.green,
                ),
              );
              _pendingChanges.clear();
              context.read<DosenNilaiBloc>().add(LoadNilaiKelas(widget.kelasId));
            } else if (state is DosenNilaiError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
          builder: (context, state) {
            if (state is DosenNilaiInitial) {
              return const Center(child: Text('Memuat...'));
            } else if (state is DosenNilaiLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is DosenNilaiSubmitting) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Menyimpan...'),
                  ],
                ),
              );
            } else if (state is DosenNilaiLoaded) {
              return _buildNilaiTable(state.nilaiList);

            } else if (state is DosenNilaiError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(state.message),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<DosenNilaiBloc>().add(LoadNilaiKelas(widget.kelasId)),
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }

  Widget _buildNilaiTable(List<NilaiKelas> nilaiList) {
    if (nilaiList.isEmpty) {
      return const Center(
        child: Text('Belum ada mahasiswa yang mengambil mata kuliah ini'),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 100),
      child: SingleChildScrollView(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: MaterialStateProperty.all(Colors.blue.shade50),
            columnSpacing: 24,
            columns: const [
              DataColumn(label: Text('No')),
              DataColumn(label: Text('NIM')),
              DataColumn(label: Text('Nama Mahasiswa')),
              DataColumn(label: Text('Tugas')),
              DataColumn(label: Text('UTS')),
              DataColumn(label: Text('UAS')),
              DataColumn(label: Text('Akhir')),
              DataColumn(label: Text('Huruf')),
              DataColumn(label: Text('Status')),
            ],
            rows: nilaiList.asMap().entries.map((entry) {
              final index = entry.key;
              final nilai = entry.value;
              
              // Initialize controllers
              if (!_tugasControllers.containsKey(nilai.krsId)) {
                _tugasControllers[nilai.krsId] = TextEditingController(
                  text: nilai.nilaiTugas?.toString() ?? '',
                );
                _utsControllers[nilai.krsId] = TextEditingController(
                  text: nilai.nilaiUts?.toString() ?? '',
                );
                _uasControllers[nilai.krsId] = TextEditingController(
                  text: nilai.nilaiUas?.toString() ?? '',
                );
              }

              return DataRow(
                color: MaterialStateProperty.all(
                  _pendingChanges.any((c) => c.krsId == nilai.krsId)
                      ? Colors.yellow.shade50
                      : null,
                ),
                cells: [
                  DataCell(Text('${index + 1}')),
                  DataCell(Text(nilai.nim)),
                  DataCell(
                    SizedBox(
                      width: 200,
                      child: Text(
                        nilai.namaMahasiswa,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  DataCell(_buildNilaiField(nilai.krsId, _tugasControllers[nilai.krsId]!)),
                  DataCell(_buildNilaiField(nilai.krsId, _utsControllers[nilai.krsId]!)),
                  DataCell(_buildNilaiField(nilai.krsId, _uasControllers[nilai.krsId]!)),
                  DataCell(Text(nilai.nilaiAkhir?.toStringAsFixed(1) ?? '-')),
                  DataCell(Text(nilai.nilaiHuruf ?? '-')),
                  DataCell(
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: nilai.sudahDiproses ? Colors.green : Colors.orange,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        nilai.sudahDiproses ? 'Sudah' : 'Belum',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildNilaiField(int krsId, TextEditingController controller) {
    return SizedBox(
      width: 60,
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          isDense: true,
        ),
        onChanged: (value) {
          final tugas = double.tryParse(_tugasControllers[krsId]?.text ?? '');
          final uts = double.tryParse(_utsControllers[krsId]?.text ?? '');
          final uas = double.tryParse(_uasControllers[krsId]?.text ?? '');
          _markAsDirty(krsId, tugas, uts, uas);
          setState(() {});
        },
      ),
    );
  }
}


