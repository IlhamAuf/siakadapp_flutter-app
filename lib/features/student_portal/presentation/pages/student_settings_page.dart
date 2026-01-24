import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/cubit/theme_cubit.dart';
import '../../../../core/theme/cubit/theme_state.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class StudentSettingsPage extends StatefulWidget {
  const StudentSettingsPage({super.key});

  @override
  State<StudentSettingsPage> createState() => _StudentSettingsPageState();
}

class _StudentSettingsPageState extends State<StudentSettingsPage> {
  bool _notificationsEnabled = true;
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  String _selectedLanguage = 'Bahasa Indonesia';

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          // Modern App Bar with gradient
          SliverAppBar(
            expandedHeight: 120.h,
            floating: false,
            pinned: true,
            backgroundColor: isDarkMode ? AppColors.darkSurface : const Color(0xFF6366F1),
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => context.pop(),
            ),
            titleSpacing: 5.w,
            title: Text(
              'Pengaturan',
              style: TextStyle(
                fontSize: 18.sp,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Gradient Background
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: isDarkMode
                            ? [
                                const Color(0xFF0F172A), // Slate 900
                                const Color(0xFF1E40AF), // Blue 800
                              ]
                            : [
                                const Color(0xFF6366F1),
                                const Color(0xFF8B5CF6),
                                const Color(0xFFA855F7),
                              ],
                      ),
                    ),
                  ),
                  // Decorative circles
                  Positioned(
                    top: -80,
                    right: -80,
                    child: Container(
                      width: 200.w,
                      height: 200.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Account Settings Section
                  _buildSectionHeader('Akun'),
                  SizedBox(height: 12.h),
                  _buildSettingsCard([
                    _buildSettingsTile(
                      icon: Icons.person_rounded,
                      title: 'Edit Profil',
                      subtitle: 'Ubah informasi profil Anda',
                      color: const Color(0xFF6366F1),
                      onTap: () => context.go('/student/profile/edit'),
                    ),
                    _buildSettingsTile(
                      icon: Icons.lock_rounded,
                      title: 'Ubah Password',
                      subtitle: 'Ganti kata sandi akun',
                      color: const Color(0xFF8B5CF6),
                      onTap: () {
                        _showChangePasswordDialog(context);
                      },
                    ),
                    _buildSettingsTile(
                      icon: Icons.email_rounded,
                      title: 'Email',
                      subtitle: 'Kelola alamat email',
                      color: const Color(0xFF06B6D4),
                      onTap: () {},
                      isLast: true,
                    ),
                  ]),

                  SizedBox(height: 24.h),

                  // Notification Settings
                  _buildSectionHeader('Notifikasi'),
                  SizedBox(height: 12.h),
                  _buildSettingsCard([
                    _buildSwitchTile(
                      icon: Icons.notifications_rounded,
                      title: 'Notifikasi',
                      subtitle: 'Aktifkan semua notifikasi',
                      color: const Color(0xFFF59E0B),
                      value: _notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          _notificationsEnabled = value;
                          if (!value) {
                            _emailNotifications = false;
                            _pushNotifications = false;
                          }
                        });
                      },
                    ),
                    _buildSwitchTile(
                      icon: Icons.email_rounded,
                      title: 'Email Notifikasi',
                      subtitle: 'Terima notifikasi via email',
                      color: const Color(0xFF10B981),
                      value: _emailNotifications,
                      onChanged: _notificationsEnabled
                          ? (value) {
                              setState(() {
                                _emailNotifications = value;
                              });
                            }
                          : null,
                    ),
                    _buildSwitchTile(
                      icon: Icons.phone_android_rounded,
                      title: 'Push Notifikasi',
                      subtitle: 'Terima notifikasi push',
                      color: const Color(0xFFEC4899),
                      value: _pushNotifications,
                      onChanged: _notificationsEnabled
                          ? (value) {
                              setState(() {
                                _pushNotifications = value;
                              });
                            }
                          : null,
                      isLast: true,
                    ),
                  ]),

                  SizedBox(height: 24.h),

                  // Appearance Settings
                  _buildSectionHeader('Tampilan'),
                  SizedBox(height: 12.h),
                  _buildSettingsCard([
                    BlocBuilder<ThemeCubit, ThemeState>(
                      builder: (context, themeState) {
                        // Use lighter icon color in dark mode for visibility
                        final iconColor = isDarkMode 
                            ? const Color(0xFF60A5FA) // Light blue for dark mode
                            : const Color(0xFF1F2937); // Dark for light mode
                        
                        return _buildSwitchTile(
                          icon: Icons.dark_mode_rounded,
                          title: 'Mode Gelap',
                          subtitle: 'Aktifkan tema gelap',
                          color: iconColor,
                          value: themeState.isDarkMode,
                          onChanged: (value) {
                            context.read<ThemeCubit>().toggleTheme();
                          },
                        );
                      },
                    ),
                    _buildSettingsTile(
                      icon: Icons.language_rounded,
                      title: 'Bahasa',
                      subtitle: _selectedLanguage,
                      color: const Color(0xFF6366F1),
                      onTap: () {
                        _showLanguageDialog(context);
                      },
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      isLast: true,
                    ),
                  ]),

                  SizedBox(height: 24.h),

                  // Privacy & Security
                  _buildSectionHeader('Privasi & Keamanan'),
                  SizedBox(height: 12.h),
                  _buildSettingsCard([
                    _buildSettingsTile(
                      icon: Icons.privacy_tip_rounded,
                      title: 'Kebijakan Privasi',
                      subtitle: 'Baca kebijakan privasi kami',
                      color: const Color(0xFF8B5CF6),
                      onTap: () {},
                    ),
                    _buildSettingsTile(
                      icon: Icons.security_rounded,
                      title: 'Keamanan',
                      subtitle: 'Pengaturan keamanan akun',
                      color: const Color(0xFF10B981),
                      onTap: () {},
                    ),
                    _buildSettingsTile(
                      icon: Icons.shield_rounded,
                      title: 'Verifikasi Dua Faktor',
                      subtitle: 'Tambahkan lapisan keamanan',
                      color: const Color(0xFFEF4444),
                      onTap: () {},
                      isLast: true,
                    ),
                  ]),

                  SizedBox(height: 24.h),

                  // Help & Support
                  _buildSectionHeader('Bantuan & Dukungan'),
                  SizedBox(height: 12.h),
                  _buildSettingsCard([
                    _buildSettingsTile(
                      icon: Icons.help_rounded,
                      title: 'Pusat Bantuan',
                      subtitle: 'Dapatkan bantuan dan dukungan',
                      color: const Color(0xFF06B6D4),
                      onTap: () {},
                    ),
                    _buildSettingsTile(
                      icon: Icons.contact_support_rounded,
                      title: 'Hubungi Kami',
                      subtitle: 'Kirim pesan ke tim support',
                      color: const Color(0xFFF59E0B),
                      onTap: () {},
                    ),
                    _buildSettingsTile(
                      icon: Icons.info_rounded,
                      title: 'Tentang Aplikasi',
                      subtitle: 'Versi 1.0.0',
                      color: const Color(0xFF6366F1),
                      onTap: () {},
                      isLast: true,
                    ),
                  ]),

                  SizedBox(height: 32.h),

                  // FAQ Section
                  _buildSectionHeader('Pertanyaan yang Sering Diajukan (FAQ)'),
                  SizedBox(height: 12.h),
                  _buildFAQSection(),

                  SizedBox(height: 32.h),

                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _showLogoutDialog(context),
                      icon: const Icon(Icons.logout_rounded),
                      label: const Text('Keluar dari Akun'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEF4444),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),

                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Container(
          width: 4.w,
          height: 24.h,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? const Color(0xFFF1F5F9) : const Color(0xFF1F2937),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark 
            ? const Color(0xFF2B2A2A) 
            : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDarkMode ? Border.all(color: Colors.white.withOpacity(0.1)) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
    Widget? trailing,
    bool isLast = false,
  }) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: Colors.grey.withOpacity(0.1),
                  width: 1,
                ),
              ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(isLast ? 20 : 0),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        color.withOpacity(0.1),
                        color.withOpacity(0.05),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    icon,
                    size: 24.sp,
                    color: color,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: isDarkMode ? const Color(0xFFF1F5F9) : const Color(0xFF1F2937),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: isDarkMode ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                trailing ??
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16.sp,
                      color: const Color(0xFF9CA3AF),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required bool value,
    required Function(bool)? onChanged,
    bool isLast = false,
  }) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: Colors.grey.withOpacity(0.1),
                  width: 1,
                ),
              ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  color.withOpacity(0.1),
                  color.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              size: 24.sp,
              color: color,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: isDarkMode ? const Color(0xFFF1F5F9) : const Color(0xFF1F2937),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: isDarkMode ? const Color(0xFFCBD5E1) : const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: color,
          ),
        ],
      ),
    );
  }

  Widget _buildFAQSection() {
    final faqs = [
      {
        'question': 'Bagaimana cara mengubah password?',
        'answer':
            'Anda dapat mengubah password melalui menu Pengaturan > Akun > Ubah Password. Masukkan password lama Anda, kemudian masukkan password baru dan konfirmasi password baru tersebut.',
      },
      {
        'question': 'Bagaimana cara mengisi KRS?',
        'answer':
            'Untuk mengisi KRS, buka menu KRS dari dashboard atau menu utama. Klik tombol "Tambah KRS", pilih mata kuliah yang tersedia, lalu klik simpan. KRS Anda akan menunggu persetujuan dari Dosen Pembimbing Akademik.',
      },
      {
        'question': 'Dimana saya bisa melihat jadwal kuliah?',
        'answer':
            'Jadwal kuliah dapat dilihat di menu Jadwal. Anda akan melihat jadwal kuliah per hari beserta informasi ruangan, dosen, dan waktu perkuliahan.',
      },
      {
        'question': 'Bagaimana cara melihat nilai?',
        'answer':
            'Nilai dapat dilihat melalui menu Nilai. Di sana Anda dapat melihat nilai per semester, IPK, dan transkrip nilai lengkap Anda.',
      },
      {
        'question': 'Bagaimana cara membayar tagihan?',
        'answer':
            'Buka menu Tagihan untuk melihat semua tagihan Anda. Pilih tagihan yang ingin dibayar, kemudian ikuti instruksi pembayaran yang tersedia. Anda dapat membayar melalui transfer bank atau metode pembayaran lainnya.',
      },
      {
        'question': 'Apa yang harus dilakukan jika lupa password?',
        'answer':
            'Jika lupa password, klik "Lupa Password" di halaman login. Masukkan email Anda dan ikuti instruksi yang dikirimkan ke email untuk mereset password.',
      },
      {
        'question': 'Bagaimana cara menghubungi Dosen PA?',
        'answer':
            'Informasi Dosen Pembimbing Akademik (PA) Anda dapat dilihat di halaman Profil. Anda dapat menghubungi dosen PA melalui email atau nomor telepon yang tertera.',
      },
      {
        'question': 'Apakah bisa mengubah data pribadi?',
        'answer':
            'Beberapa data pribadi dapat diubah melalui menu Edit Profil. Namun untuk data seperti NIM, program studi, dan angkatan, Anda perlu menghubungi bagian akademik kampus.',
      },
    ];

    return Column(
      children: faqs.asMap().entries.map((entry) {
        return _buildFAQItem(
          entry.value['question']!,
          entry.value['answer']!,
          entry.key == faqs.length - 1,
        );
      }).toList(),
    );
  }

  Widget _buildFAQItem(String question, String answer, bool isLast) {
    return Container(
      margin: EdgeInsets.only(bottom: isLast ? 0 : 12.h),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark 
            ? const Color(0xFF2B2A2A) 
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Theme.of(context).brightness == Brightness.dark 
            ? Border.all(color: Colors.white.withOpacity(0.1)) 
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          childrenPadding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
          leading: Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF6366F1).withOpacity(0.1),
                  const Color(0xFF8B5CF6).withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.help_outline_rounded,
              color: const Color(0xFF6366F1),
              size: 24.sp,
            ),
          ),
          title: Text(
            question,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).brightness == Brightness.dark 
                  ? const Color(0xFFF1F5F9) 
                  : const Color(0xFF1F2937),
            ),
          ),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                answer,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Theme.of(context).brightness == Brightness.dark 
                      ? const Color(0xFFCBD5E1) 
                      : const Color(0xFF6B7280),
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.lock_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text('Ubah Password'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: oldPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password Lama',
                prefixIcon: const Icon(Icons.lock_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            TextField(
              controller: newPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password Baru',
                prefixIcon: const Icon(Icons.lock_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Konfirmasi Password Baru',
                prefixIcon: const Icon(Icons.lock_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Implement password change logic
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Password berhasil diubah'),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6366F1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('Pilih Bahasa'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Bahasa Indonesia'),
              value: 'Bahasa Indonesia',
              groupValue: _selectedLanguage,
              onChanged: (value) {
                setState(() {
                  _selectedLanguage = value!;
                });
                Navigator.pop(dialogContext);
              },
            ),
            RadioListTile<String>(
              title: const Text('English'),
              value: 'English',
              groupValue: _selectedLanguage,
              onChanged: (value) {
                setState(() {
                  _selectedLanguage = value!;
                });
                Navigator.pop(dialogContext);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.logout_rounded,
                color: Color(0xFFEF4444),
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text('Keluar dari Akun'),
          ],
        ),
        content: const Text(
          'Apakah Anda yakin ingin keluar dari akun?',
          style: TextStyle(fontSize: 15),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<AuthBloc>().add(LogoutRequested());
              context.go('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}
