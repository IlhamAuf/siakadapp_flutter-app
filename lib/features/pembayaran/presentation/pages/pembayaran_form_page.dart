import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/pembayaran.dart';
import '../bloc/pembayaran_bloc.dart';
import '../bloc/pembayaran_event.dart';
import '../bloc/pembayaran_state.dart';

class PembayaranFormPage extends StatefulWidget {
  const PembayaranFormPage({super.key});

  @override
  State<PembayaranFormPage> createState() => _PembayaranFormPageState();
}

class _PembayaranFormPageState extends State<PembayaranFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _jumlahBayarController = TextEditingController();
  final _tanggalBayarController = TextEditingController();
  final _metodeBayarController = TextEditingController();
  final _buktiBayarController = TextEditingController();
  int? _selectedMahasiswaId;
  int? _selectedTagihanId;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _tanggalBayarController.text = DateFormat('yyyy-MM-dd').format(_selectedDate);
  }

  @override
  void dispose() {
    _jumlahBayarController.dispose();
    _tanggalBayarController.dispose();
    _metodeBayarController.dispose();
    _buktiBayarController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _tanggalBayarController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PembayaranBloc>()..add(LoadPembayaranForm()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tambah Pembayaran'),
        ),
        body: BlocConsumer<PembayaranBloc, PembayaranState>(
          listener: (context, state) {
            if (state.status == PembayaranStatus.success) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
              Navigator.pop(context, true);
            } else if (state.status == PembayaranStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            if (state.status == PembayaranStatus.loading && state.mahasiswaList.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<int>(
                      value: _selectedMahasiswaId,
                      decoration: const InputDecoration(
                        labelText: 'Mahasiswa',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                      items: state.mahasiswaList.map((m) {
                        return DropdownMenuItem(
                          value: m.mahasiswaId,
                          child: Text('${m.namaMahasiswa} (${m.nim})'),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _selectedMahasiswaId = value),
                      validator: (value) => value == null ? 'Pilih Mahasiswa' : null,
                    ),
                    SizedBox(height: 16.h),
                    DropdownButtonFormField<int>(
                      value: _selectedTagihanId,
                      decoration: const InputDecoration(
                        labelText: 'Tagihan',
                        prefixIcon: Icon(Icons.receipt),
                        border: OutlineInputBorder(),
                      ),
                      items: state.tagihanList.where((t) => _selectedMahasiswaId == null || t.mahasiswaId == _selectedMahasiswaId).map((t) {
                        return DropdownMenuItem(
                          value: t.tagihanId,
                          child: Text('Tagihan #${t.tagihanId} - Rp ${t.jumlahTagihan}'),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _selectedTagihanId = value),
                      validator: (value) => value == null ? 'Pilih Tagihan' : null,
                    ),
                    SizedBox(height: 16.h),
                    AppTextField(
                      label: 'Jumlah Bayar',
                      controller: _jumlahBayarController,
                      prefixIcon: const Icon(Icons.attach_money),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Jumlah Bayar harus diisi';
                        if (double.tryParse(value) == null) return 'Jumlah tidak valid';
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: AbsorbPointer(
                        child: AppTextField(
                          label: 'Tanggal Bayar',
                          controller: _tanggalBayarController,
                          prefixIcon: const Icon(Icons.calendar_today),
                          validator: (value) => value == null || value.isEmpty ? 'Tanggal harus diisi' : null,
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    AppTextField(
                      label: 'Metode Bayar',
                      controller: _metodeBayarController,
                      prefixIcon: const Icon(Icons.payment),
                      hint: 'Contoh: Transfer Bank',
                    ),
                    SizedBox(height: 16.h),
                    AppTextField(
                      label: 'Bukti Bayar (URL/Keterangan)',
                      controller: _buktiBayarController,
                      prefixIcon: const Icon(Icons.image),
                      hint: 'Contoh: bukti_transfer.jpg',
                    ),
                    SizedBox(height: 32.h),
                    AppButton(
                      text: 'Simpan',
                      onPressed: state.status == PembayaranStatus.loading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                context.read<PembayaranBloc>().add(
                                      CreatePembayaranEvent(
                                        Pembayaran(
                                          pembayaranId: 0,
                                          tagihanId: _selectedTagihanId!,
                                          mahasiswaId: _selectedMahasiswaId!,
                                          jumlahBayar: double.parse(_jumlahBayarController.text),
                                          tanggalBayar: _selectedDate.toIso8601String(),
                                          metodeBayar: _metodeBayarController.text,
                                          buktiBayar: _buktiBayarController.text,
                                        ),
                                      ),
                                    );
                              }
                            },
                      isLoading: state.status == PembayaranStatus.loading,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
