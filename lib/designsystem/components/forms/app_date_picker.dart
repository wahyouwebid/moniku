import 'package:flutter/material.dart';
import '../../../core/foundation/theme/theme.dart';

class AppDatePicker extends StatelessWidget {
  final String label;
  final DateTime? selectedDate;
  final ValueChanged<DateTime?> onDateSelected;
  final DateTime firstDate;
  final DateTime lastDate;

  /// Teks hint saat belum ada tanggal dipilih
  final String? hint;

  /// Tampilkan tombol X untuk clear tanggal (nullable date)
  final bool clearable;

  const AppDatePicker({
    super.key,
    required this.label,
    required this.selectedDate,
    required this.onDateSelected,
    required this.firstDate,
    required this.lastDate,
    this.hint,
    this.clearable = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textPrimary = theme.colorScheme.onSurface;
    final textSecondary = textPrimary.withValues(alpha: 0.6);
    final textHint = textPrimary.withValues(alpha: 0.35);
    final fillColor = isDark ? const Color(0xFF2A2A3E) : AppColors.surfaceVariant;
    final borderColor = isDark ? const Color(0xFF3A3A52) : AppColors.border;

    final displayText = selectedDate != null
        ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
        : hint;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.labelMedium.copyWith(
            color: textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        InkWell(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: selectedDate ?? DateTime.now(),
              firstDate: firstDate,
              lastDate: lastDate,
            );
            if (picked != null) onDateSelected(picked);
          },
          borderRadius: AppRadius.borderLg,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.base,
              vertical: 14,
            ),
            decoration: BoxDecoration(
              color: fillColor,
              borderRadius: AppRadius.borderLg,
              border: Border.all(color: borderColor),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_today_outlined, color: textSecondary, size: 18),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    displayText ?? '',
                    style: AppTypography.bodyMedium.copyWith(
                      color: selectedDate != null ? textPrimary : textHint,
                    ),
                  ),
                ),
                if (clearable && selectedDate != null)
                  GestureDetector(
                    onTap: () => onDateSelected(null),
                    child: Icon(Icons.close, size: 16, color: textSecondary),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

