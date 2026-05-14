import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moniku/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../../../designsystem/components/buttons/app_button.dart';
import '../../../../designsystem/components/forms/app_amount_field.dart';
import '../../../../designsystem/components/forms/app_date_picker.dart';
import '../../../../designsystem/components/forms/app_text_field.dart';
import '../../../../shared/dependencies/injection.dart';
import '../../../../shared/utils/formatters/currency_formatter.dart';
import '../../domain/entities/savings_goal.dart';
import '../cubit/savings_cubit.dart';
import '../states/savings_state.dart';

class SavingsFormPage extends StatefulWidget {
  final int? goalId;

  const SavingsFormPage({super.key, this.goalId});

  @override
  State<SavingsFormPage> createState() => _SavingsFormPageState();
}

class _SavingsFormPageState extends State<SavingsFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _targetController = TextEditingController();
  final _currentController = TextEditingController();
  final _bankNameController = TextEditingController();
  final _accountTypeController = TextEditingController();
  DateTime? _deadline;

  bool get _isEditing => widget.goalId != null;

  void _populateFields(SavingsGoal goal) {
    _nameController.text = goal.name;
    _targetController.text = CurrencyFormatter.formatNoSymbol(goal.targetAmount);
    _currentController.text = goal.currentAmount > 0
        ? CurrencyFormatter.formatNoSymbol(goal.currentAmount)
        : '';
    _bankNameController.text = goal.bankName ?? '';
    _accountTypeController.text = goal.accountType ?? '';
    setState(() => _deadline = goal.deadline);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetController.dispose();
    _currentController.dispose();
    _bankNameController.dispose();
    _accountTypeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (_) {
        final cubit = SavingsCubit(
          getAllSavings: getIt(),
          getById: getIt(),
          createGoal: getIt(),
          updateGoal: getIt(),
          deleteGoal: getIt(),
        );
        if (_isEditing) cubit.loadById(widget.goalId!);
        return cubit;
      },
      child: BlocListener<SavingsCubit, SavingsState>(
        listener: (context, state) {
          if (state is SavingsDetailLoaded) {
            _populateFields(state.goal);
          } else if (state is SavingsSaved) {
            context.pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.savingsSaved)),
            );
          } else if (state is SavingsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            title: Text(_isEditing ? l10n.savingsEditSavings : l10n.savingsAddSavings),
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
                  AppTextField(
                    label: l10n.savingsGoalName,
                    hint: l10n.savingsGoalNameHint,
                    controller: _nameController,
                    validator: (v) => v == null || v.isEmpty ? l10n.validationRequired(l10n.savingsGoalName) : null,
                  ),
                  const SizedBox(height: AppSpacing.base),
                  AppAmountField(
                    label: l10n.savingsTargetAmount,
                    controller: _targetController,
                    validator: (v) {
                      if (v == null || v.isEmpty) return l10n.validationRequired(l10n.savingsTargetAmount);
                      final amount = CurrencyFormatter.parse(v);
                      if (amount == null || amount <= 0) return l10n.validationInvalidAmount;
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.base),
                  AppAmountField(
                    label: l10n.savingsCurrentAmount,
                    controller: _currentController,
                  ),
                  const SizedBox(height: AppSpacing.base),
                  AppDatePicker(
                    label: l10n.savingsDeadline,
                    selectedDate: _deadline,
                    onDateSelected: (picked) => setState(() => _deadline = picked),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                    hint: l10n.transactionSelectDate,
                    clearable: true,
                  ),                  const SizedBox(height: AppSpacing.base),
                  Text(
                    l10n.savingsBankInfo,
                    style: AppTypography.titleSmall.copyWith(color: Theme.of(context).colorScheme.onSurface),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppTextField(
                    label: l10n.savingsBankName,
                    hint: l10n.savingsBankNameHint,
                    controller: _bankNameController,
                  ),
                  const SizedBox(height: AppSpacing.base),
                  AppTextField(
                    label: l10n.savingsAccountType,
                    hint: l10n.savingsAccountTypeHint,
                    controller: _accountTypeController,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  BlocBuilder<SavingsCubit, SavingsState>(
                    builder: (context, state) {
                      return AppButton(
                        label: _isEditing ? l10n.savingsEditSavings : l10n.savingsAddSavings,
                        fullWidth: true,
                        size: AppButtonSize.large,
                        isLoading: state is SavingsLoading,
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


  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    final goal = SavingsGoal(
      id: widget.goalId ?? 0,
      name: _nameController.text.trim(),
      targetAmount: CurrencyFormatter.parse(_targetController.text) ?? 0,
      currentAmount: _currentController.text.isEmpty
          ? 0
          : CurrencyFormatter.parse(_currentController.text) ?? 0,
      deadline: _deadline,
      bankName: _bankNameController.text.isEmpty
          ? null
          : _bankNameController.text.trim(),
      accountType: _accountTypeController.text.isEmpty
          ? null
          : _accountTypeController.text.trim(),
      createdAt: DateTime.now(),
    );

    final cubit = context.read<SavingsCubit>();
    if (_isEditing) {
      cubit.updateGoal(goal);
    } else {
      cubit.addGoal(goal);
    }
  }
}
