import 'package:equatable/equatable.dart';

enum AppThemeMode { light, dark, system }

class SettingsState extends Equatable {
  final String locale;
  final AppThemeMode themeMode;

  const SettingsState({
    this.locale = 'id',
    this.themeMode = AppThemeMode.light,
  });

  SettingsState copyWith({String? locale, AppThemeMode? themeMode}) {
    return SettingsState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  List<Object?> get props => [locale, themeMode];
}

