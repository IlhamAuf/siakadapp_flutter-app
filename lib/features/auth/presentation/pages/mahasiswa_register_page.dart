import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/auth_bloc.dart';

class MahasiswaRegisterPage extends StatefulWidget {
  const MahasiswaRegisterPage({super.key});

  @override
  State<MahasiswaRegisterPage> createState() => _MahasiswaRegisterPageState();
}

class _MahasiswaRegisterPageState extends State<MahasiswaRegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _mahasiswaIdController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _mahasiswaIdController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _register() {
    if (_formKey.currentState!.validate()) {
      // Check password match
      if (_passwordController.text != _confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Password dan konfirmasi password tidak cocok'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        return;
      }

      context.read<AuthBloc>().add(
            RegisterMahasiswaRequested(
              mahasiswaId: int.parse(_mahasiswaIdController.text),
              username: _usernameController.text.trim(),
              password: _passwordController.text,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is RegistrationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
            // Navigate back to login after 2 seconds
            Future.delayed(const Duration(seconds: 2), () {
              if (mounted) {
                context.go('/login');
              }
            });
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return Stack(
            children: [
              // Gradient Background
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF6366F1),
                      Color(0xFF8B5CF6),
                      Color(0xFFA855F7),
                    ],
                  ),
                ),
              ),
              // Decorative circles
              Positioned(
                top: -100,
                right: -100,
                child: Container(
                  width: 300.w,
                  height: 300.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
              ),
              Positioned(
                bottom: -80,
                left: -80,
                child: Container(
                  width: 250.w,
                  height: 250.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
              ),
              // Content
              SafeArea(
                child: Column(
                  children: [
                    // Back Button
                    Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back, color: Colors.white),
                              onPressed: () => context.pop(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Scrollable Content
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Logo
                              Container(
                                padding: EdgeInsets.all(16.w),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.3),
                                    width: 2,
                                  ),
                                ),
                                child: Icon(
                                  Icons.school_rounded,
                                  size: 48.sp,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                'Daftar Sebagai Mahasiswa',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 28.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withOpacity(0.3),
                                      offset: const Offset(0, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                'Buat akun baru untuk mengakses sistem',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.white.withOpacity(0.9),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 32.h),

                              // Registration Card
                              Container(
                                padding: EdgeInsets.all(24.w),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.95),
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 30,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: Form(
                                  key: _formKey,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      // Info Card
                                      Container(
                                        padding: EdgeInsets.all(14.w),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              const Color(0xFF6366F1).withOpacity(0.1),
                                              const Color(0xFF8B5CF6).withOpacity(0.1),
                                            ],
                                          ),
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(
                                            color: const Color(0xFF6366F1).withOpacity(0.3),
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              padding: EdgeInsets.all(8.w),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF6366F1).withOpacity(0.2),
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Icon(
                                                Icons.info_outline,
                                                color: const Color(0xFF6366F1),
                                                size: 20.sp,
                                              ),
                                            ),
                                            SizedBox(width: 12.w),
                                            Expanded(
                                              child: Text(
                                                'ID Mahasiswa dapat dilihat dari admin atau kartu mahasiswa Anda',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: const Color(0xFF6366F1),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 24.h),

                                      // Mahasiswa ID Field
                                      AppTextField(
                                        label: 'ID Mahasiswa',
                                        hint: 'Contoh: 123',
                                        controller: _mahasiswaIdController,
                                        enabled: !isLoading,
                                        keyboardType: TextInputType.number,
                                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                        prefixIcon: const Icon(Icons.badge_outlined),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return AppStrings.errorFieldRequired;
                                          }
                                          if (int.tryParse(value) == null) {
                                            return 'ID harus berupa angka';
                                          }
                                          return null;
                                        },
                                      ),
                                      SizedBox(height: 16.h),

                                      // Username Field
                                      AppTextField(
                                        label: AppStrings.username,
                                        hint: 'Pilih username unik',
                                        controller: _usernameController,
                                        enabled: !isLoading,
                                        prefixIcon: const Icon(Icons.person_outline),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return AppStrings.errorFieldRequired;
                                          }
                                          if (value.length < 4) {
                                            return 'Username minimal 4 karakter';
                                          }
                                          return null;
                                        },
                                      ),
                                      SizedBox(height: 16.h),

                                      // Password Field
                                      AppTextField(
                                        label: AppStrings.password,
                                        hint: 'Minimal 6 karakter',
                                        controller: _passwordController,
                                        enabled: !isLoading,
                                        obscureText: _obscurePassword,
                                        prefixIcon: const Icon(Icons.lock_outline),
                                        suffixIcon: IconButton(
                                          icon: Icon(
                                            _obscurePassword
                                                ? Icons.visibility_outlined
                                                : Icons.visibility_off_outlined,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              _obscurePassword = !_obscurePassword;
                                            });
                                          },
                                        ),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return AppStrings.errorFieldRequired;
                                          }
                                          if (value.length < 6) {
                                            return 'Password minimal 6 karakter';
                                          }
                                          return null;
                                        },
                                      ),
                                      SizedBox(height: 16.h),

                                      // Confirm Password Field
                                      AppTextField(
                                        label: 'Konfirmasi Password',
                                        hint: 'Masukkan ulang password',
                                        controller: _confirmPasswordController,
                                        enabled: !isLoading,
                                        obscureText: _obscureConfirmPassword,
                                        prefixIcon: const Icon(Icons.lock_outline),
                                        suffixIcon: IconButton(
                                          icon: Icon(
                                            _obscureConfirmPassword
                                                ? Icons.visibility_outlined
                                                : Icons.visibility_off_outlined,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              _obscureConfirmPassword = !_obscureConfirmPassword;
                                            });
                                          },
                                        ),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return AppStrings.errorFieldRequired;
                                          }
                                          return null;
                                        },
                                      ),
                                      SizedBox(height: 32.h),

                                      // Register Button
                                      AppButton(
                                        text: 'Daftar',
                                        onPressed: isLoading ? null : _register,
                                        isLoading: isLoading,
                                      ),
                                      SizedBox(height: 16.h),

                                      // Already have account
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Sudah punya akun? ',
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              color: const Color(0xFF6B7280),
                                            ),
                                          ),
                                          TextButton(
                                            onPressed: isLoading ? null : () => context.go('/login'),
                                            style: TextButton.styleFrom(
                                              foregroundColor: const Color(0xFF6366F1),
                                              padding: EdgeInsets.zero,
                                              minimumSize: Size.zero,
                                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                            ),
                                            child: Text(
                                              'Login',
                                              style: TextStyle(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 24.h),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
