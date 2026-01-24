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

class _MahasiswaRegisterPageState extends State<MahasiswaRegisterPage> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _mahasiswaIdController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);

    _backgroundAnimation = Tween<double>(begin: 0, end: 20).animate(
      CurvedAnimation(parent: _backgroundController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _mahasiswaIdController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _backgroundController.dispose();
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
      backgroundColor: Colors.white,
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
              // Clean Gradient Background
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFF3F4F6), // Very light grey/blue
                      Color(0xFFE0E7FF), // Light indigo tint
                    ],
                  ),
                ),
              ),

              // Animated Floating Shapes
              AnimatedBuilder(
                animation: _backgroundAnimation,
                builder: (context, child) {
                  return Stack(
                    children: [
                      Positioned(
                        top: -50 + _backgroundAnimation.value,
                        right: -50,
                        child: Container(
                          width: 300.w,
                          height: 300.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF6366F1).withOpacity(0.1),
                                const Color(0xFF8B5CF6).withOpacity(0.05),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 100 + _backgroundAnimation.value,
                        left: -80,
                        child: Container(
                          width: 200.w,
                          height: 200.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF3B82F6).withOpacity(0.1),
                                const Color(0xFF6366F1).withOpacity(0.05),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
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
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF4B5563)),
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
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF6366F1).withOpacity(0.2),
                                      blurRadius: 20,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.school_rounded,
                                  size: 40.sp,
                                  color: const Color(0xFF6366F1),
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                'Daftar Sebagai Mahasiswa',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1F2937),
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                'Buat akun baru untuk mengakses sistem',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: const Color(0xFF6B7280),
                                ),
                              ),
                              SizedBox(height: 32.h),

                              // Registration Card
                              Container(
                                padding: EdgeInsets.all(24.w),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 40,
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
                                          color: const Color(0xFFEEF2FF),
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(
                                            color: const Color(0xFFC7D2FE),
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.info_outline_rounded,
                                              color: const Color(0xFF6366F1),
                                              size: 20.sp,
                                            ),
                                            SizedBox(width: 12.w),
                                            Expanded(
                                              child: Text(
                                                'ID Mahasiswa dapat dilihat dari admin atau kartu mahasiswa Anda',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: const Color(0xFF4338CA),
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
                                        prefixIcon: const Icon(Icons.person_outline_rounded),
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
                                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                                        suffixIcon: IconButton(
                                          icon: Icon(
                                            _obscurePassword
                                                ? Icons.visibility_outlined
                                                : Icons.visibility_off_outlined,
                                            size: 20.sp,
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
                                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                                        suffixIcon: IconButton(
                                          icon: Icon(
                                            _obscureConfirmPassword
                                                ? Icons.visibility_outlined
                                                : Icons.visibility_off_outlined,
                                            size: 20.sp,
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
