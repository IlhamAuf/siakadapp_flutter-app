import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../domain/entities/berita.dart';
import '../bloc/berita_bloc.dart';

class BeritaFormPage extends StatelessWidget {
  const BeritaFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<BeritaBloc>(),
      child: const BeritaFormView(),
    );
  }
}

class BeritaFormView extends StatefulWidget {
  const BeritaFormView({super.key});

  @override
  State<BeritaFormView> createState() => _BeritaFormViewState();
}

class _BeritaFormViewState extends State<BeritaFormView> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _kontenController = TextEditingController();
  final _kategoriController = TextEditingController();
  final _gambarUrlController = TextEditingController();
  bool _isPublished = true;

  @override
  void dispose() {
    _judulController.dispose();
    _kontenController.dispose();
    _kategoriController.dispose();
    _gambarUrlController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final berita = Berita(
        id: 0, // ID will be ignored by backend for creation
        judul: _judulController.text,
        konten: _kontenController.text,
        penulis: '', // Backend handles this
        kategori: _kategoriController.text,
        gambarUrl: _gambarUrlController.text.isEmpty ? null : _gambarUrlController.text,
        isPublished: _isPublished,
        tanggalTerbit: '', // Backend handles this
      );

      context.read<BeritaBloc>().add(CreateBeritaEvent(berita));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BeritaBloc, BeritaState>(
      listenWhen: (previous, current) => previous.formStatus != current.formStatus,
      listener: (context, state) {
        if (state.formStatus == BeritaFormStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message ?? 'Berita berhasil ditambahkan')),
          );
          context.pop(); // Go back to list
        } else if (state.formStatus == BeritaFormStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message ?? 'Gagal menambahkan berita')),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tambah Berita'),
        ),
        body: BlocBuilder<BeritaBloc, BeritaState>(
          builder: (context, state) {
            if (state.formStatus == BeritaFormStatus.loading) {
              return const AppLoading(message: 'Menyimpan berita...');
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                      controller: _judulController,
                      decoration: const InputDecoration(
                        labelText: 'Judul Berita',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Judul tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                    TextFormField(
                      controller: _kategoriController,
                      decoration: const InputDecoration(
                        labelText: 'Kategori',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Kategori tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                    TextFormField(
                      controller: _gambarUrlController,
                      decoration: const InputDecoration(
                        labelText: 'URL Gambar (Opsional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    TextFormField(
                      controller: _kontenController,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        labelText: 'Konten Berita',
                        border: OutlineInputBorder(),
                        alignLabelWithHint: true,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Konten tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                    SwitchListTile(
                      title: const Text('Publikasikan'),
                      value: _isPublished,
                      onChanged: (value) {
                        setState(() {
                          _isPublished = value;
                        });
                      },
                    ),
                    SizedBox(height: 24.h),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                        ),
                        child: const Text('Simpan Berita'),
                      ),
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
