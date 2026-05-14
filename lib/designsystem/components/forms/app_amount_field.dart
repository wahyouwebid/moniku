import 'package:flutter/material.dart';
import '../../../core/foundation/theme/theme.dart';
import '../../../shared/utils/rupiah_input_formatter.dart';

class AppAmountField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final String currency;

  const AppAmountField({
    super.key,
    required this.label,
    required this.controller,
    this.validator,
    this.currency = 'Rp',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textPrimary = theme.colorScheme.onSurface;
    final textSecondary = textPrimary.withValues(alpha: 0.6);
    final fillColor = isDark ? const Color(0xFF2A2A3E) : AppColors.surfaceVariant;
    final borderColor = isDark ? const Color(0xFF3A3A52) : AppColors.border;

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
        FormField<String>(
          validator: validator != null ? (_) => validator!(controller.text) : null,
          builder: (field) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: fillColor,
                  borderRadius: AppRadius.borderLg,
                  border: Border.all(
                    color: field.hasError ? AppColors.error : borderColor,
                  ),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 16, right: 4),
                      child: Text(
                        currency,
                        style: AppTypography.bodyMedium.copyWith(
                          color: textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextFormField(
                        controller: controller,
                        keyboardType: TextInputType.number,
                        inputFormatters: [RupiahInputFormatter()],
                        style: AppTypography.bodyMedium.copyWith(color: textPrimary),
                        onChanged: (_) => field.didChange(controller.text),
                        decoration: const InputDecoration(
                          hintText: '0',
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          filled: false,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (field.hasError)
                Padding(
                  padding: const EdgeInsets.only(top: 6, left: 12),
                  child: Text(
                    field.errorText!,
                    style: AppTypography.labelSmall.copyWith(color: AppColors.error),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

