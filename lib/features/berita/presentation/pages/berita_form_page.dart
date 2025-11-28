import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/app_loading.dart';
import '../../domain/entities/berita.dart';
import '../bloc/berita_bloc.dart';

class BeritaFormPage extends StatelessWidget {
  final Berita? berita;

  const BeritaFormPage({super.key, this.berita});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<BeritaBloc>(),
      child: BeritaFormView(berita: berita),
    );
  }
}

class BeritaFormView extends StatefulWidget {
  final Berita? berita;

  const BeritaFormView({super.key, this.berita});

  @override
  State<BeritaFormView> createState() => _BeritaFormViewState();
}

class _BeritaFormViewState extends State<BeritaFormView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _judulController;
  late TextEditingController _kontenController;
  late TextEditingController _kategoriController;
  late TextEditingController _gambarUrlController;
  late bool _isPublished;

  @override
  void initState() {
    super.initState();
    final berita = widget.berita;
    _judulController = TextEditingController(text: berita?.judul ?? '');
    _kontenController = TextEditingController(text: berita?.konten ?? '');
    _kategoriController = TextEditingController(text: berita?.kategori ?? '');
    _gambarUrlController = TextEditingController(text: berita?.gambarUrl ?? '');
    _isPublished = berita?.isPublished ?? true;
  }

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
        id: widget.berita?.id ?? 0,
        judul: _judulController.text,
        konten: _kontenController.text,
        penulis: widget.berita?.penulis ?? '', // Backend handles this for create, preserve for update
        kategori: _kategoriController.text,
        gambarUrl: _gambarUrlController.text.isEmpty ? null : _gambarUrlController.text,
        isPublished: _isPublished,
        tanggalTerbit: widget.berita?.tanggalTerbit ?? '', // Backend handles this
      );

      if (widget.berita != null) {
        context.read<BeritaBloc>().add(UpdateBeritaEvent(berita));
      } else {
        context.read<BeritaBloc>().add(CreateBeritaEvent(berita));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BeritaBloc, BeritaState>(
      listenWhen: (previous, current) => previous.formStatus != current.formStatus,
      listener: (context, state) {
        if (state.formStatus == BeritaFormStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message ?? (widget.berita != null ? 'Berita berhasil diperbarui' : 'Berita berhasil ditambahkan'))),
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
          title: Text(widget.berita != null ? 'Edit Berita' : 'Tambah Berita'),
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
                        child: Text(widget.berita != null ? 'Simpan Perubahan' : 'Simpan Berita'),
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
