import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../mahasiswa/data/models/mahasiswa_model.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';
import '../../domain/entities/tagihan.dart';
import '../bloc/tagihan_bloc.dart';
import '../bloc/tagihan_event.dart';
import '../bloc/tagihan_state.dart';
import '../../../tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart';
import '../../../tahun_akademik/domain/entities/tahun_akademik.dart';

class TagihanFormPage extends StatefulWidget {
  final Tagihan? tagihan;

  const TagihanFormPage({super.key, this.tagihan});

  @override
  State<TagihanFormPage> createState() => _TagihanFormPageState();
}

class _TagihanFormPageState extends State<TagihanFormPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Form Controllers
  final _jumlahController = TextEditingController();
  final _tanggalJatuhTempoController = TextEditingController();
  
  // Data
  MahasiswaModel? _selectedMahasiswa;
  String _jenisTagihan = 'SPP';
  String _semester = '1'; 
  int? _tahunAkademikId; // Changed to nullable to support dynamic selection
  String _statusBayar = 'Belum Lunas';
  DateTime? _selectedDate;

  final List<String> _jenisTagihanOptions = ['SPP', 'DPP', 'Wisuda', 'KKN', 'Lainnya'];
  final List<String> _semesterOptions = List.generate(14, (index) => (index + 1).toString());
  final List<String> _statusBayarOptions = ['Belum Lunas', 'Lunas'];
  
  // Removed hardcoded _tahunAkademikOptions

  @override
  void initState() {
    super.initState();
    // Load Tahun Akademik List
    context.read<TahunAkademikBloc>().add(LoadTahunAkademikList());

    if (widget.tagihan != null) {
      final t = widget.tagihan!;
      _selectedMahasiswa = t.mahasiswa as MahasiswaModel?; 
      _jenisTagihan = t.jenisTagihan;
      _semester = t.semester;
      _jumlahController.text = t.jumlah.toStringAsFixed(0);
      _statusBayar = t.statusBayar;
      _selectedDate = t.tanggalJatuhTempo;
      _tanggalJatuhTempoController.text = DateFormat('dd/MM/yyyy').format(t.tanggalJatuhTempo);
      _tahunAkademikId = t.tahunAkademikId;
    }
  }

  @override
  void dispose() {
    _jumlahController.dispose();
    _tanggalJatuhTempoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.tagihan == null ? 'Buat Tagihan Baru' : 'Edit Tagihan'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: BlocListener<TagihanBloc, TagihanState>(
        listener: (context, state) {
          if (state.status == TagihanStatus.success && state.message != null) {
             ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message!)),
            );
            context.pop();
          } else if (state.status == TagihanStatus.failure) {
             ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message ?? 'Gagal menyimpan tagihan')),
            );
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMahasiswaSelector(),
                SizedBox(height: 16.h),
                BlocBuilder<TahunAkademikBloc, TahunAkademikState>(
                  builder: (context, state) {
                    if (state is TahunAkademikLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is TahunAkademikLoaded) {
                       final list = state.tahunAkademikList;
                       if (list.isNotEmpty && _tahunAkademikId == null) {
                         // Set default if null
                         WidgetsBinding.instance.addPostFrameCallback((_) {
                           setState(() {
                             _tahunAkademikId = list[0].tahunAkademikId;
                           });
                         });
                       }
                       
                       return DropdownButtonFormField<int>(
                          decoration: const InputDecoration(
                            labelText: 'Tahun Akademik',
                            border: OutlineInputBorder(),
                          ),
                          value: _tahunAkademikId,
                          items: list.map((ta) {
                            return DropdownMenuItem<int>(
                              value: ta.tahunAkademikId,
                              child: Text("${ta.namaTahun} - ${ta.semester}"),
                            );
                          }).toList(),
                          onChanged: (val) => setState(() => _tahunAkademikId = val),
                          validator: (val) => val == null ? 'Wajib dipilih' : null,
                       );
                    } else if (state is TahunAkademikError) {
                      return Text('Error: ${state.message}', style: const TextStyle(color: Colors.red));
                    }
                    return const SizedBox.shrink();
                  },
                ),
                SizedBox(height: 16.h),
                _buildDropdownField(
                  label: 'Jenis Tagihan',
                  value: _jenisTagihan,
                  items: _jenisTagihanOptions,
                  onChanged: (val) => setState(() => _jenisTagihan = val!),
                ),
                SizedBox(height: 16.h),
                _buildDropdownField(
                  label: 'Semester',
                  value: _semester,
                  items: _semesterOptions,
                  onChanged: (val) => setState(() => _semester = val!),
                ),
                SizedBox(height: 16.h),
                TextFormField(
                  controller: _jumlahController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Jumlah Tagihan (Rp)',
                    border: OutlineInputBorder(),
                    prefixText: 'Rp ',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Wajib diisi';
                    if (double.tryParse(value) == null) return 'Harus berupa angka valid';
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                _buildDropdownField(
                  label: 'Status Pembayaran',
                  value: _statusBayar,
                  items: _statusBayarOptions,
                  onChanged: (val) => setState(() => _statusBayar = val!),
                ),
                SizedBox(height: 16.h),
                TextFormField(
                  controller: _tanggalJatuhTempoController,
                  readOnly: true,
                  decoration: const InputDecoration(
                    labelText: 'Tanggal Jatuh Tempo',
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.calendar_today),
                  ),
                  onTap: _pickDate,
                  validator: (value) => value == null ? 'Wajib diisi' : null,
                ),
                SizedBox(height: 32.h),
                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(widget.tagihan == null ? 'Buat Tagihan' : 'Simpan Perubahan'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ... (Keep existing _buildMahasiswaSelector, _buildDropdownField, _pickDate, _showStudentSearchDialog)
  
  // Re-include helper methods to ensure they are not cut off
  Widget _buildMahasiswaSelector() {
    // In edit mode, show read-only field
    if (widget.tagihan != null) {
      final mahasiswaInfo = widget.tagihan!.mahasiswa != null
          ? '${widget.tagihan!.mahasiswa!.namaMahasiswa} (${widget.tagihan!.mahasiswa!.nim})'
          : 'Mahasiswa ID: ${widget.tagihan!.mahasiswaId}';
      
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Mahasiswa', style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 8.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    mahasiswaInfo,
                    style: const TextStyle(color: Colors.black87),
                  ),
                ),
                const Icon(Icons.lock, color: Colors.grey, size: 20),
              ],
            ),
          ),
        ],
      );
    }
    
    // In create mode, show selector
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Mahasiswa', style: Theme.of(context).textTheme.titleMedium),
        SizedBox(height: 8.h),
        InkWell(
          onTap: _showStudentSearchDialog,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _selectedMahasiswa != null
                        ? '${_selectedMahasiswa!.namaMahasiswa} (${_selectedMahasiswa!.nim})'
                        : 'Pilih Mahasiswa',
                    style: TextStyle(
                      color: _selectedMahasiswa != null ? Colors.black : Colors.grey[600],
                    ),
                  ),
                ),
                const Icon(Icons.search),
              ],
            ),
          ),
        ),
        if (_selectedMahasiswa == null)
           Padding(
             padding: EdgeInsets.only(top: 8.h),
             child: Text('Mahasiswa wajib dipilih', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
           ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      value: value,
      items: items.map((item) {
        return DropdownMenuItem(value: item, child: Text(item));
      }).toList(),
      onChanged: onChanged,
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _tanggalJatuhTempoController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  void _showStudentSearchDialog() {
    showDialog(
      context: context,
      builder: (_) => BlocProvider(
        create: (context) => getIt<MahasiswaBloc>()..add(const LoadMahasiswaList(page: 1, perPage: 10)),
        child: _StudentSearchDialog(
          onSelect: (mahasiswa) {
            setState(() {
              _selectedMahasiswa = mahasiswa;
            });
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() && _tahunAkademikId != null) {
      // For create mode, need to select mahasiswa
      if (widget.tagihan == null && _selectedMahasiswa == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Silakan pilih mahasiswa')),
        );
        return;
      }
      
      final mahasiswaId = widget.tagihan?.mahasiswaId ?? _selectedMahasiswa!.mahasiswaId;
      
      final tagihan = Tagihan(
        tagihanId: widget.tagihan?.tagihanId ?? 0,
        mahasiswaId: mahasiswaId,
        tahunAkademikId: _tahunAkademikId,
        jenisTagihan: _jenisTagihan,
        semester: _semester,
        jumlah: double.parse(_jumlahController.text),
        statusBayar: _statusBayar,
        tanggalJatuhTempo: _selectedDate!,
        tanggalBayar: widget.tagihan?.tanggalBayar,
        tanggalTerbit: widget.tagihan?.tanggalTerbit, // Pass field
      );

      if (widget.tagihan == null) {
        context.read<TagihanBloc>().add(CreateTagihan(tagihan));
      } else {
        context.read<TagihanBloc>().add(UpdateTagihan(tagihan));
      }
    }
  }
}

class _StudentSearchDialog extends StatefulWidget {
  final Function(MahasiswaModel) onSelect;

  const _StudentSearchDialog({required this.onSelect});

  @override
  State<_StudentSearchDialog> createState() => _StudentSearchDialogState();
}

class _StudentSearchDialogState extends State<_StudentSearchDialog> {
  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Cari Mahasiswa'),
      content: SizedBox(
        width: double.maxFinite,
        height: 400.h,
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari Nama / NIM...',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    context.read<MahasiswaBloc>().add(
                          LoadMahasiswaList(query: _searchController.text),
                        );
                  },
                ),
              ),
              onSubmitted: (val) {
                context.read<MahasiswaBloc>().add(LoadMahasiswaList(query: val));
              },
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: BlocBuilder<MahasiswaBloc, MahasiswaState>(
                builder: (context, state) {
                  if (state.status == MahasiswaStatus.loading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state.status == MahasiswaStatus.failure) {
                    return Center(child: Text(state.message ?? 'Gagal memuat'));
                  }
                  
                  if (state.mahasiswaList.isEmpty) {
                    return const Center(child: Text('Tidak ada mahasiswa ditemukan'));
                  }

                  return ListView.builder(
                    itemCount: state.mahasiswaList.length,
                    itemBuilder: (context, index) {
                      final m = state.mahasiswaList[index];
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text(m.namaMahasiswa[0]),
                        ),
                        title: Text(m.namaMahasiswa),
                        subtitle: Text(m.nim),
                        onTap: () => widget.onSelect(m),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
      ],
    );
  }
}
