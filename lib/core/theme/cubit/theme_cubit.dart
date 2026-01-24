import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme_state.dart';

/// Cubit untuk mengelola theme (dark/light mode)
class ThemeCubit extends Cubit<ThemeState> {
  static const String _themePreferenceKey = 'is_dark_mode';

  ThemeCubit() : super(const ThemeState()) {
    _loadTheme();
  }

  /// Load theme preference dari shared preferences
  Future<void> _loadTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isDarkMode = prefs.getBool(_themePreferenceKey) ?? false;
      emit(state.copyWith(isDarkMode: isDarkMode));
    } catch (e) {
      // Jika error, gunakan default light mode
      emit(const ThemeState(isDarkMode: false));
    }
  }

  /// Toggle antara dark dan light mode
  Future<void> toggleTheme() async {
    final newValue = !state.isDarkMode;
    await _saveTheme(newValue);
    emit(state.copyWith(isDarkMode: newValue));
  }

  /// Set theme secara spesifik
  Future<void> setTheme(bool isDark) async {
    await _saveTheme(isDark);
    emit(state.copyWith(isDarkMode: isDark));
  }

  /// Simpan theme preference ke shared preferences
  Future<void> _saveTheme(bool isDarkMode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_themePreferenceKey, isDarkMode);
    } catch (e) {
      // Silently fail - theme masih bisa berubah di session saat ini
    }
  }
}
