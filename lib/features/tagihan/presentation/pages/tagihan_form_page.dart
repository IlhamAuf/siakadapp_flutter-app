import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart' as mb;
import '../../../tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart' as tab;
import '../../domain/entities/tagihan.dart';
import '../bloc/tagihan_bloc.dart';
import '../bloc/tagihan_state.dart';
import '../bloc/tagihan_event.dart';

class TagihanFormPage extends StatefulWidget {
  const TagihanFormPage({super.key});

  @override
  State<TagihanFormPage> createState() => _TagihanFormPageState();
}

class _TagihanFormPageState extends State<TagihanFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _jumlahController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _tanggalJatuhTempoController = TextEditingController();

  int? _selectedMahasiswaId;
  int? _selectedTahunAkademikId;

  @override
  void dispose() {
    _jumlahController.dispose();
    _deskripsiController.dispose();
    _tanggalJatuhTempoController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedMahasiswaId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih Mahasiswa')),
        );
        return;
      }
      if (_selectedTahunAkademikId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih Tahun Akademik')),
        );
        return;
      }

      final tagihan = Tagihan(
        tagihanId: 0, // 0 for create
        mahasiswaId: _selectedMahasiswaId!,
        tahunAkademikId: _selectedTahunAkademikId!,
        jumlahTagihan: double.parse(_jumlahController.text),
        deskripsi: _deskripsiController.text,
        tanggalJatuhTempo: _tanggalJatuhTempoController.text,
        tanggalTerbit: DateTime.now().toIso8601String().split('T')[0],
        statusPembayaran: 'Belum Lunas', // Default
      );

      context.read<TagihanBloc>().add(CreateTagihanEvent(tagihan));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<mb.MahasiswaBloc>(
          create: (_) => getIt<mb.MahasiswaBloc>()..add(mb.LoadMahasiswaList()),
        ),
        BlocProvider<tab.TahunAkademikBloc>(
          create: (_) => getIt<tab.TahunAkademikBloc>()..add(tab.LoadTahunAkademikList()),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Buat Tagihan'),
        ),
        body: BlocListener<TagihanBloc, TagihanState>(
          listener: (context, state) {
            if (state is TagihanSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
              // Clear form for next entry
              _jumlahController.clear();
              _deskripsiController.clear();
              _tanggalJatuhTempoController.clear();
              // Keep dropdown selections
            } else if (state is TagihanError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Mahasiswa Dropdown
                  BlocBuilder<mb.MahasiswaBloc, mb.MahasiswaState>(
                    builder: (context, state) {
                      if (state.status == mb.MahasiswaStatus.loading && state.mahasiswaList.isEmpty) {
                         return const CircularProgressIndicator();
                      }
                      return DropdownButtonFormField<int>(
                        value: _selectedMahasiswaId,
                        decoration: const InputDecoration(
                          labelText: 'Mahasiswa',
                          border: OutlineInputBorder(),
                        ),
                        items: state.mahasiswaList.map<DropdownMenuItem<int>>((m) {
                          return DropdownMenuItem<int>(
                            value: m.mahasiswaId,
                            child: Text('${m.nim} - ${m.namaMahasiswa}'),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() => _selectedMahasiswaId = value);
                        },
                      );
                    },
                  ),
                  SizedBox(height: 16.h),

                  // Tahun Akademik Dropdown
                  BlocBuilder<tab.TahunAkademikBloc, tab.TahunAkademikState>(
                    builder: (context, state) {
                      if (state is tab.TahunAkademikLoaded) {
                        return DropdownButtonFormField<int>(
                          value: _selectedTahunAkademikId,
                          decoration: const InputDecoration(
                            labelText: 'Tahun Akademik',
                            border: OutlineInputBorder(),
                          ),
                          items: state.tahunAkademikList.map<DropdownMenuItem<int>>((ta) {
                            return DropdownMenuItem<int>(
                              value: ta.tahunAkademikId,
                              child: Text(ta.namaTahun),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() => _selectedTahunAkademikId = value);
                          },
                        );
                      }
                      return const CircularProgressIndicator();
                    },
                  ),
                  SizedBox(height: 16.h),

                  AppTextField(
                    controller: _jumlahController,
                    label: 'Jumlah Tagihan',
                    hint: 'Contoh: 5000000',
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Jumlah tagihan tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    controller: _deskripsiController,
                    label: 'Deskripsi',
                    hint: 'Contoh: SPP Semester Ganjil',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Deskripsi tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppTextField(
                    controller: _tanggalJatuhTempoController,
                    label: 'Tanggal Jatuh Tempo',
                    hint: 'YYYY-MM-DD',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Tanggal jatuh tempo tidak boleh kosong';
                      }
                      return null;
                    },
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                      );
                      if (date != null) {
                        _tanggalJatuhTempoController.text =
                            date.toIso8601String().split('T')[0];
                      }
                    },
                    readOnly: true,
                  ),
                  SizedBox(height: 24.h),
                  AppButton(
                    text: 'Simpan',
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
