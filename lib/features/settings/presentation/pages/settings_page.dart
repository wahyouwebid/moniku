import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moniku/l10n/app_localizations.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../../../designsystem/components/cards/app_card.dart';
import '../cubit/settings_cubit.dart';
import '../states/settings_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(title: Text(l10n.settingsTitle)),
          body: ListView(
            padding: const EdgeInsets.all(AppSpacing.base),
            children: [
              _buildSectionHeader(context, l10n.settingsGeneral),
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                child: Column(
                  children: [
                    _buildLanguageTile(context, state),
                    const Divider(height: 1),
                    _buildThemeTile(context, state),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.base),
              _buildSectionHeader(context, l10n.settingsAppInfo),
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                child: Column(
                  children: [
                    _buildInfoTile(context, icon: Icons.info_outline, title: l10n.settingsAppVersion, value: '1.0.0'),
                    const Divider(height: 1),
                    _buildInfoTile(context, icon: Icons.person_outline, title: l10n.settingsDeveloper, value: l10n.settingsDeveloperName),
                    const Divider(height: 1),
                    _buildInfoTile(context, icon: Icons.favorite_outline, title: l10n.settingsAboutApp, value: l10n.appTagline),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Center(
                child: Text(
                  '${l10n.appName} v1.0.0\nMade with ❤️ by ${l10n.settingsDeveloperName}',
                  textAlign: TextAlign.center,
                  style: AppTypography.bodySmall.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final textSecondary = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      child: Text(
        title,
        style: AppTypography.labelMedium.copyWith(
          color: textSecondary,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildLanguageTile(BuildContext context, SettingsState state) {
    final l10n = AppLocalizations.of(context)!;
    final textPrimary = Theme.of(context).colorScheme.onSurface;
    final textSecondary = textPrimary.withValues(alpha: 0.6);
    return ListTile(
      leading: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: AppRadius.borderMd),
        child: const Icon(Icons.language, color: AppColors.primary, size: 20),
      ),
      title: Text(l10n.settingsLanguage, style: AppTypography.bodyMedium.copyWith(color: textPrimary)),
      subtitle: Text(state.locale == 'id' ? l10n.languageId : l10n.languageEn, style: AppTypography.bodySmall.copyWith(color: textSecondary)),
      trailing: Icon(Icons.chevron_right, color: textSecondary),
      onTap: () => _showLanguageDialog(context, state),
    );
  }

  Widget _buildThemeTile(BuildContext context, SettingsState state) {
    final l10n = AppLocalizations.of(context)!;
    final textPrimary = Theme.of(context).colorScheme.onSurface;
    final textSecondary = textPrimary.withValues(alpha: 0.6);
    final themeLabel = switch (state.themeMode) {
      AppThemeMode.light => l10n.settingsThemeLight,
      AppThemeMode.dark => l10n.settingsThemeDark,
      AppThemeMode.system => l10n.settingsThemeSystem,
    };
    return ListTile(
      leading: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(color: AppColors.secondary.withValues(alpha: 0.1), borderRadius: AppRadius.borderMd),
        child: const Icon(Icons.dark_mode_outlined, color: AppColors.secondary, size: 20),
      ),
      title: Text(l10n.settingsTheme, style: AppTypography.bodyMedium.copyWith(color: textPrimary)),
      subtitle: Text(themeLabel, style: AppTypography.bodySmall.copyWith(color: textSecondary)),
      trailing: Icon(Icons.chevron_right, color: textSecondary),
      onTap: () => _showThemeDialog(context, state),
    );
  }

  Widget _buildInfoTile(BuildContext context, {required IconData icon, required String title, required String value}) {
    final textPrimary = Theme.of(context).colorScheme.onSurface;
    final textSecondary = textPrimary.withValues(alpha: 0.6);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconBg = isDark ? const Color(0xFF2A2A3E) : AppColors.surfaceVariant;
    return ListTile(
      leading: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(color: iconBg, borderRadius: AppRadius.borderMd),
        child: Icon(icon, color: textSecondary, size: 20),
      ),
      title: Text(title, style: AppTypography.bodyMedium.copyWith(color: textPrimary)),
      trailing: Text(value, style: AppTypography.bodySmall.copyWith(color: textSecondary)),
    );
  }

  void _showLanguageDialog(BuildContext context, SettingsState state) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.settingsLanguage),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text(l10n.languageId),
              value: 'id',
              groupValue: state.locale,
              onChanged: (val) {
                if (val != null) { context.read<SettingsCubit>().changeLocale(val); Navigator.pop(ctx); }
              },
            ),
            RadioListTile<String>(
              title: Text(l10n.languageEn),
              value: 'en',
              groupValue: state.locale,
              onChanged: (val) {
                if (val != null) { context.read<SettingsCubit>().changeLocale(val); Navigator.pop(ctx); }
              },
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.commonCancel)),
        ],
      ),
    );
  }

  void _showThemeDialog(BuildContext context, SettingsState state) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.settingsTheme),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: AppThemeMode.values.map((mode) {
            final label = switch (mode) {
              AppThemeMode.light => l10n.settingsThemeLight,
              AppThemeMode.dark => l10n.settingsThemeDark,
              AppThemeMode.system => l10n.settingsThemeSystem,
            };
            return RadioListTile<AppThemeMode>(
              title: Text(label),
              value: mode,
              groupValue: state.themeMode,
              onChanged: (val) {
                if (val != null) { context.read<SettingsCubit>().changeTheme(val); Navigator.pop(ctx); }
              },
            );
          }).toList(),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.commonCancel)),
        ],
      ),
    );
  }
}
