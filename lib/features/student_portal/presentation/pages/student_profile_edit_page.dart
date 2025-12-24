import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../mahasiswa/presentation/bloc/mahasiswa_bloc.dart';

class StudentProfileEditPage extends StatefulWidget {
  const StudentProfileEditPage({super.key});

  @override
  State<StudentProfileEditPage> createState() => _StudentProfileEditPageState();
}

class _StudentProfileEditPageState extends State<StudentProfileEditPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _photoUrlController = TextEditingController();
  
  String? _selectedImagePath;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    // Load current profile data
    final profile = context.read<MahasiswaBloc>().state.mahasiswaProfile;
    if (profile != null) {
      _emailController.text = profile.email ?? '';
      _phoneController.text = profile.noTelp ?? '';
      _addressController.text = profile.alamat ?? '';
      _photoUrlController.text = profile.fotoUrl ?? '';
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _photoUrlController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      
      if (image != null) {
        setState(() {
          _selectedImagePath = image.path;
        });
        
        // Upload foto ke server - XFile works on both web and mobile
        if (mounted) {
          context.read<MahasiswaBloc>().add(UploadProfilePhoto(imageFile: image));
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal memilih foto: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _saveProfile() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<MahasiswaBloc>().add(
        UpdateMahasiswaProfile(
          email: _emailController.text.trim().isEmpty ? null : _emailController.text.trim(),
          noTelp: _phoneController.text.trim().isEmpty ? null : _phoneController.text.trim(),
          alamat: _addressController.text.trim().isEmpty ? null : _addressController.text.trim(),
          fotoUrl: _photoUrlController.text.trim().isEmpty ? null : _photoUrlController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Edit Profile',
          style: TextStyle(
            color: Theme.of(context).textTheme.displayLarge?.color,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Theme.of(context).textTheme.displayLarge?.color,
          ),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocConsumer<MahasiswaBloc, MahasiswaState>(
        listener: (context, state) {
          // Handle upload success
          if (state.status == MahasiswaStatus.success && state.uploadedPhotoUrl != null) {
            setState(() {
              _photoUrlController.text = state.uploadedPhotoUrl!;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message ?? 'Foto berhasil diupload'),
                backgroundColor: Colors.green,
              ),
            );
          }
          
          // Handle profile update success
          if (state.status == MahasiswaStatus.success && 
              state.message != null && 
              state.message!.contains('Profile berhasil')) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.green,
              ),
            );
            // Go back to profile page after successful update
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) context.pop();
            });
          } 
          
          // Handle failures
          else if (state.status == MahasiswaStatus.failure && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == MahasiswaStatus.loading;
          final profile = state.mahasiswaProfile;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Photo Section
                  Card(
                    elevation: isDark ? 0 : 2,
                    color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: isDark ? Colors.white.withOpacity(0.1) : Colors.transparent,
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(24.w),
                      child: Column(
                        children: [
                          // Avatar
                          GestureDetector(
                            onTap: isLoading ? null : _pickImage,
                            child: Stack(
                              children: [
                                Container(
                                  width: 120.w,
                                  height: 120.w,
                                  decoration: BoxDecoration(
                                    color: (isDark ? Colors.blue.shade400 : const Color(0xFF667eea)).withOpacity(0.1),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isDark ? Colors.blue.shade400 : const Color(0xFF667eea),
                                      width: 3,
                                    ),
                                  ),
                                  child: _photoUrlController.text.isNotEmpty
                                      ? ClipOval(
                                          child: Image.network(
                                            _photoUrlController.text,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Icon(
                                                Icons.person,
                                                size: 60.sp,
                                                color: isDark ? Colors.blue.shade400 : const Color(0xFF667eea),
                                              );
                                            },
                                          ),
                                        )
                                      : Icon(
                                          Icons.person,
                                          size: 60.sp,
                                          color: isDark ? Colors.blue.shade400 : const Color(0xFF667eea),
                                        ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    padding: EdgeInsets.all(8.w),
                                    decoration: BoxDecoration(
                                      color: isDark ? Colors.blue.shade400 : const Color(0xFF667eea),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.camera_alt,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            'Tap untuk mengubah foto',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: isDark ? const Color(0xFF94A3B8) : Colors.grey,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          // Photo URL Field
                          TextFormField(
                            controller: _photoUrlController,
                            style: TextStyle(color: isDark ? Colors.white : Colors.black),
                            decoration: InputDecoration(
                              labelText: 'URL Foto Profile',
                              labelStyle: TextStyle(color: isDark ? const Color(0xFFCBD5E1) : Colors.grey),
                              hintText: 'https://example.com/photo.jpg',
                              hintStyle: TextStyle(color: isDark ? Colors.grey : Colors.grey.shade400),
                              prefixIcon: Icon(Icons.link, color: isDark ? Colors.blue.shade300 : Colors.grey),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300),
                              ),
                              helperText: 'Masukkan URL foto atau tap ikon kamera di atas',
                              helperStyle: TextStyle(color: isDark ? const Color(0xFF94A3B8) : Colors.grey),
                              helperMaxLines: 2,
                            ),
                            keyboardType: TextInputType.url,
                            enabled: !isLoading,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Read-Only Info Card
                  Card(
                    elevation: isDark ? 0 : 2,
                    color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: isDark ? Colors.white.withOpacity(0.1) : Colors.transparent,
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Data Tetap',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          _buildReadOnlyField(context, 'Nama', profile?.namaMahasiswa ?? '-'),
                          _buildReadOnlyField(context, 'NIM', profile?.nim ?? '-'),
                          _buildReadOnlyField(context, 'Program Studi', profile?.namaProdi ?? '-'),
                          _buildReadOnlyField(context, 'Angkatan', profile?.angkatan.toString() ?? '-'),
                          SizedBox(height: 8.h),
                          Text(
                            '* Data di atas hanya dapat diubah oleh admin',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.orange,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Personal Info Section
                  Card(
                    elevation: isDark ? 0 : 2,
                    color: isDark ? const Color(0xFF2B2A2A) : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: isDark ? Colors.white.withOpacity(0.1) : Colors.transparent,
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Data yang Dapat Diubah',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          
                          // Email Field
                          TextFormField(
                            controller: _emailController,
                            style: TextStyle(color: isDark ? Colors.white : Colors.black),
                            decoration: InputDecoration(
                              labelText: 'Email',
                              labelStyle: TextStyle(color: isDark ? const Color(0xFFCBD5E1) : Colors.grey),
                              prefixIcon: Icon(Icons.email_outlined, color: isDark ? Colors.blue.shade300 : Colors.grey),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300),
                              ),
                            ),
                            keyboardType: TextInputType.emailAddress,
                            enabled: !isLoading,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return null; // Optional field
                              }
                              if (!value.contains('@')) {
                                return 'Email tidak valid';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 16.h),
                          
                          // Phone Field
                          TextFormField(
                            controller: _phoneController,
                            style: TextStyle(color: isDark ? Colors.white : Colors.black),
                            decoration: InputDecoration(
                              labelText: 'No. Telepon',
                              labelStyle: TextStyle(color: isDark ? const Color(0xFFCBD5E1) : Colors.grey),
                              prefixIcon: Icon(Icons.phone_outlined, color: isDark ? Colors.blue.shade300 : Colors.grey),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300),
                              ),
                            ),
                            keyboardType: TextInputType.phone,
                            enabled: !isLoading,
                          ),
                          SizedBox(height: 16.h),
                          
                          // Address Field
                          TextFormField(
                            controller: _addressController,
                            style: TextStyle(color: isDark ? Colors.white : Colors.black),
                            decoration: InputDecoration(
                              labelText: 'Alamat',
                              labelStyle: TextStyle(color: isDark ? const Color(0xFFCBD5E1) : Colors.grey),
                              prefixIcon: Icon(Icons.location_on_outlined, color: isDark ? Colors.blue.shade300 : Colors.grey),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.shade300),
                              ),
                            ),
                            maxLines: 3,
                            enabled: !isLoading,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Save Button
                  ElevatedButton(
                    onPressed: isLoading ? null : _saveProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? const Color(0xFF1E40AF) : const Color(0xFF667eea),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: 20.h,
                            width: 20.w,
                            child: const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            'Simpan Perubahan',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),

                  SizedBox(height: 16.h),

                  // Cancel Button
                  OutlinedButton(
                    onPressed: isLoading ? null : () => context.pop(),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      side: BorderSide(color: isDark ? Colors.blue.shade400 : const Color(0xFF667eea)),
                      foregroundColor: isDark ? Colors.blue.shade400 : const Color(0xFF667eea),
                    ),
                    child: const Text('Batal'),
                  ),

                  SizedBox(height: 32.h),

                  // Add extra padding at bottom for floating navbar
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildReadOnlyField(BuildContext context, String label, String value) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          SizedBox(
            width: 120.w,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13.sp,
                color: isDark ? const Color(0xFF94A3B8) : Colors.grey.shade600,
              ),
            ),
          ),
          Text(
            ': ',
            style: TextStyle(
              fontSize: 13.sp,
              color: isDark ? const Color(0xFF94A3B8) : Colors.grey.shade600,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13.sp,
                color: isDark ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
