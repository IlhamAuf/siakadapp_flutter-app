import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../dosen/presentation/bloc/dosen_bloc.dart';
import '../../../mata_kuliah/presentation/bloc/mata_kuliah_bloc.dart';
import '../../../tahun_akademik/presentation/bloc/tahun_akademik_bloc.dart';
import '../../domain/entities/kelas.dart';
import '../bloc/kelas_bloc.dart';
import '../bloc/kelas_event.dart';
import '../bloc/kelas_state.dart';

class KelasFormPage extends StatefulWidget {
  final Kelas? kelas;

  const KelasFormPage({super.key, this.kelas});

  @override
  State<KelasFormPage> createState() => _KelasFormPageState();
}

class _KelasFormPageState extends State<KelasFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaKelasController = TextEditingController();
  final _kodeKelasController = TextEditingController();
  final _kuotaController = TextEditingController();

  int? _selectedMataKuliahId;
  int? _selectedTahunAkademikId;
  int? _selectedDosenId;

  @override
  void initState() {
    super.initState();
    if (widget.kelas != null) {
      _namaKelasController.text = widget.kelas!.namaKelas;
      _kodeKelasController.text = widget.kelas!.kodeKelas;
      _kuotaController.text = widget.kelas!.kuota.toString();
      _selectedMataKuliahId = widget.kelas!.matakuliahId;
      _selectedTahunAkademikId = widget.kelas!.tahunAkademikId;
      _selectedDosenId = widget.kelas!.dosenId;
    }
  }

  @override
  void dispose() {
    _namaKelasController.dispose();
    _kodeKelasController.dispose();
    _kuotaController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedMataKuliahId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih Mata Kuliah')),
        );
        return;
      }
      if (_selectedTahunAkademikId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih Tahun Akademik')),
        );
        return;
      }
      if (_selectedDosenId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih Dosen')),
        );
        return;
      }

      final kelas = Kelas(
        kelasId: widget.kelas?.kelasId ?? 0,
        matakuliahId: _selectedMataKuliahId!,
        tahunAkademikId: _selectedTahunAkademikId!,
        dosenId: _selectedDosenId!,
        namaKelas: _namaKelasController.text,
        kodeKelas: _kodeKelasController.text,
        kuota: int.parse(_kuotaController.text),
      );

      if (widget.kelas == null) {
        context.read<KelasBloc>().add(CreateKelasEvent(kelas));
      } else {
        context.read<KelasBloc>().add(UpdateKelasEvent(kelas));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MataKuliahBloc>(
          create: (_) => getIt<MataKuliahBloc>()..add(LoadMataKuliahList()),
        ),
        BlocProvider<TahunAkademikBloc>(
          create: (_) => getIt<TahunAkademikBloc>()..add(LoadTahunAkademikList()),
        ),
        BlocProvider<DosenBloc>(
          create: (_) => getIt<DosenBloc>()..add(LoadDosenList()),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.kelas != null ? 'Edit Kelas' : 'Tambah Kelas'),
        ),
        body: BlocListener<KelasBloc, KelasState>(
          listener: (context, state) {
            if (state is KelasOperationSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
              if (widget.kelas == null) {
                // Create mode: Clear form for next entry
                _namaKelasController.clear();
                _kuotaController.clear();
                // Keep dropdown selections for convenience
              } else {
                // Edit mode: Close page
                Navigator.pop(context);
              }
            } else if (state is KelasError) {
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
                  // Mata Kuliah Dropdown
                  BlocBuilder<MataKuliahBloc, MataKuliahState>(
                    builder: (context, state) {
                      if (state.status == MataKuliahStatus.loading && state.mataKuliahList.isEmpty) {
                         return const CircularProgressIndicator();
                      }
                      return DropdownButtonFormField<int>(
                        value: _selectedMataKuliahId,
                        decoration: const InputDecoration(
                          labelText: 'Mata Kuliah',
                          border: OutlineInputBorder(),
                        ),
                        items: state.mataKuliahList.map((mk) {
                          return DropdownMenuItem(
                            value: mk.matakuliahId,
                            child: Text('${mk.kodeMk} - ${mk.namaMk}'),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() => _selectedMataKuliahId = value);
                        },
                      );
                    },
                  ),
                  SizedBox(height: 16.h),

                  // Tahun Akademik Dropdown
                  BlocBuilder<TahunAkademikBloc, TahunAkademikState>(
                    builder: (context, state) {
                      if (state is TahunAkademikLoaded) {
                        return DropdownButtonFormField<int>(
                          value: _selectedTahunAkademikId,
                          decoration: const InputDecoration(
                            labelText: 'Tahun Akademik',
                            border: OutlineInputBorder(),
                          ),
                          items: state.tahunAkademikList.map((ta) {
                            return DropdownMenuItem(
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

                  // Dosen Dropdown
                  BlocBuilder<DosenBloc, DosenState>(
                    builder: (context, state) {
                      if (state.status == DosenStatus.loading && state.dosenList.isEmpty) {
                         return const CircularProgressIndicator();
                      }
                      return DropdownButtonFormField<int>(
                        value: _selectedDosenId,
                        decoration: const InputDecoration(
                          labelText: 'Dosen Pengampu',
                          border: OutlineInputBorder(),
                        ),
                        items: state.dosenList.map((dosen) {
                          return DropdownMenuItem(
                            value: dosen.dosenId,
                            child: Text(dosen.namaDosen),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() => _selectedDosenId = value);
                        },
                      );
                    },
                  ),
                  SizedBox(height: 16.h),

                  AppTextField(
                    controller: _namaKelasController,
                    label: 'Nama Kelas',
                    hint: 'Contoh: A',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama kelas tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),

                  AppTextField(
                    controller: _kodeKelasController,
                    label: 'Kode Kelas',
                    hint: 'Contoh: IF-A',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Kode kelas tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),

                  AppTextField(
                    controller: _kuotaController,
                    label: 'Kuota',
                    hint: 'Contoh: 40',
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Kuota tidak boleh kosong';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Kuota harus berupa angka';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24.h),

                  AppButton(
                    onPressed: _submit,
                    text: 'Simpan',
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
