import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moniku/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../../../designsystem/components/buttons/app_button.dart';
import '../../../../designsystem/components/forms/app_amount_field.dart';
import '../../../../designsystem/components/forms/app_text_field.dart';
import '../../../../designsystem/components/forms/app_date_picker.dart';
import '../../../../shared/dependencies/injection.dart';
import '../../../../shared/utils/formatters/currency_formatter.dart';
import '../../domain/entities/transaction.dart';
import '../cubit/transaction_cubit.dart';
import '../states/transaction_state.dart';

class TransactionFormPage extends StatefulWidget {
  final int? transactionId;

  const TransactionFormPage({super.key, this.transactionId});

  @override
  State<TransactionFormPage> createState() => _TransactionFormPageState();
}

class _TransactionFormPageState extends State<TransactionFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final _notesController = TextEditingController();

  TransactionType _type = TransactionType.expense;
  TransactionCategory _category = TransactionCategory.food;
  DateTime _date = DateTime.now();

  bool get _isEditing => widget.transactionId != null;

  void _populateFields(Transaction tx) {
    _titleController.text = tx.title;
    _amountController.text = CurrencyFormatter.formatNoSymbol(tx.amount);
    _notesController.text = tx.notes ?? '';
    setState(() {
      _type = tx.type;
      _category = tx.category;
      _date = tx.date;
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (_) {
        final cubit = TransactionCubit(
          getAllTransactions: getIt(),
          getByType: getIt(),
          getById: getIt(),
          createTransaction: getIt(),
          updateTransaction: getIt(),
          deleteTransaction: getIt(),
        );
        if (_isEditing) cubit.loadById(widget.transactionId!);
        return cubit;
      },
      child: BlocListener<TransactionCubit, TransactionState>(
        listener: (context, state) {
          if (state is TransactionDetailLoaded) {
            _populateFields(state.transaction);
          } else if (state is TransactionSaved) {
            context.pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.transactionSaved)),
            );
          } else if (state is TransactionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            title: Text(_isEditing ? l10n.transactionEditTransaction : l10n.transactionAddTransaction),
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => context.pop(),
            ),
          ),
          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.base),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTypeSelector(context),
                  const SizedBox(height: AppSpacing.base),
                  AppTextField(
                    label: l10n.transactionTransactionTitle,
                    hint: l10n.transactionTitleHint,
                    controller: _titleController,
                    validator: (v) =>
                        v == null || v.isEmpty ? l10n.validationRequired(l10n.transactionTransactionTitle) : null,
                  ),
                  const SizedBox(height: AppSpacing.base),
                  AppAmountField(
                    label: l10n.transactionAmount,
                    controller: _amountController,
                    validator: (v) {
                      if (v == null || v.isEmpty) return l10n.validationRequired(l10n.transactionAmount);
                      final amount = CurrencyFormatter.parse(v);
                      if (amount == null || amount <= 0) return l10n.validationInvalidAmount;
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.base),
                  _buildCategorySelector(context),
                  const SizedBox(height: AppSpacing.base),
                  AppDatePicker(
                    label: l10n.transactionDate,
                    selectedDate: _date,
                    onDateSelected: (picked) => setState(() => _date = picked ?? _date),
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                  ),
                  const SizedBox(height: AppSpacing.base),
                  AppTextField(
                    label: l10n.transactionNotes,
                    hint: l10n.transactionNotesHint,
                    controller: _notesController,
                    maxLines: 3,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  BlocBuilder<TransactionCubit, TransactionState>(
                    builder: (context, state) {
                      return AppButton(
                        label: _isEditing ? l10n.transactionEditTransaction : l10n.transactionAddTransaction,
                        fullWidth: true,
                        size: AppButtonSize.large,
                        isLoading: state is TransactionLoading,
                        onPressed: () => _submit(context),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeSelector(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textSecondary = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.transactionType,
          style: AppTypography.labelMedium.copyWith(color: textSecondary, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: AppSpacing.xs),
        Row(
          children: [
            Expanded(
              child: _TypeButton(
                label: l10n.transactionExpense,
                icon: Icons.arrow_upward_rounded,
                isSelected: _type == TransactionType.expense,
                selectedColor: AppColors.expense,
                isDark: isDark,
                onTap: () => setState(() {
                  _type = TransactionType.expense;
                  _category = TransactionCategory.food;
                }),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _TypeButton(
                label: l10n.transactionIncome,
                icon: Icons.arrow_downward_rounded,
                isSelected: _type == TransactionType.income,
                selectedColor: AppColors.income,
                isDark: isDark,
                onTap: () => setState(() {
                  _type = TransactionType.income;
                  _category = TransactionCategory.salary;
                }),
              ),
            ),
          ],
        ),
      ],
    );
  }


  Widget _buildCategorySelector(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textSecondary = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    final fillColor = isDark ? const Color(0xFF2A2A3E) : AppColors.surfaceVariant;
    final borderColor = isDark ? const Color(0xFF3A3A52) : AppColors.border;

    final expenseCategories = {
      TransactionCategory.food: l10n.categoryFood,
      TransactionCategory.transport: l10n.categoryTransport,
      TransactionCategory.bills: l10n.categoryBills,
      TransactionCategory.shopping: l10n.categoryShopping,
      TransactionCategory.entertainment: l10n.categoryEntertainment,
      TransactionCategory.health: l10n.categoryHealth,
      TransactionCategory.education: l10n.categoryEducation,
      TransactionCategory.other: l10n.categoryOther,
    };
    final incomeCategories = {
      TransactionCategory.salary: l10n.categorySalary,
      TransactionCategory.bonus: l10n.categoryBonus,
      TransactionCategory.freelance: l10n.categoryFreelance,
      TransactionCategory.investment: l10n.categoryInvestment,
      TransactionCategory.other: l10n.categoryOther,
    };
    final categories = _type == TransactionType.expense ? expenseCategories : incomeCategories;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.transactionCategory,
          style: AppTypography.labelMedium.copyWith(color: textSecondary, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: categories.entries.map((entry) {
            final isSelected = _category == entry.key;
            return GestureDetector(
              onTap: () => setState(() => _category = entry.key),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary.withValues(alpha: 0.12) : fillColor,
                  borderRadius: AppRadius.borderFull,
                  border: Border.all(color: isSelected ? AppColors.primary : borderColor),
                ),
                child: Text(
                  entry.value,
                  style: AppTypography.labelMedium.copyWith(
                    color: isSelected ? AppColors.primary : textSecondary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    final amount = CurrencyFormatter.parse(_amountController.text) ?? 0;
    final transaction = Transaction(
      id: widget.transactionId ?? 0,
      title: _titleController.text.trim(),
      amount: amount,
      type: _type,
      category: _category,
      date: _date,
      notes: _notesController.text.isEmpty ? null : _notesController.text.trim(),
      createdAt: DateTime.now(),
    );

    final cubit = context.read<TransactionCubit>();
    if (_isEditing) {
      cubit.updateTransaction(transaction);
    } else {
      cubit.addTransaction(transaction);
    }
  }
}

class _TypeButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final Color selectedColor;
  final bool isDark;
  final VoidCallback onTap;

  const _TypeButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.selectedColor,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textSecondary = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    final fillColor = isDark ? const Color(0xFF2A2A3E) : AppColors.surfaceVariant;
    final borderColor = isDark ? const Color(0xFF3A3A52) : AppColors.border;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor.withValues(alpha: 0.12) : fillColor,
          borderRadius: AppRadius.borderLg,
          border: Border.all(
            color: isSelected ? selectedColor : borderColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? selectedColor : textSecondary,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTypography.labelLarge.copyWith(
                color: isSelected ? selectedColor : textSecondary,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
