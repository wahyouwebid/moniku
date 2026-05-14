import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../states/settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  static const _localeKey = 'locale';
  static const _themeKey = 'theme';

  SettingsCubit() : super(const SettingsState()) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final locale = prefs.getString(_localeKey) ?? 'id';
    final themeIndex = prefs.getInt(_themeKey) ?? 0;
    final themeMode = AppThemeMode.values[themeIndex];
    emit(state.copyWith(locale: locale, themeMode: themeMode));
  }

  Future<void> changeLocale(String locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, locale);
    emit(state.copyWith(locale: locale));
  }

  Future<void> changeTheme(AppThemeMode themeMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeKey, themeMode.index);
    emit(state.copyWith(themeMode: themeMode));
  }
}

