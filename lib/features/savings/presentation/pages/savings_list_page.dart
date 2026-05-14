import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moniku/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/foundation/router/route_names.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../../../designsystem/components/cards/app_card.dart';
import '../../../../designsystem/components/states/app_states.dart';
import '../../../../shared/dependencies/injection.dart';
import '../../../../shared/utils/formatters/currency_formatter.dart';
import '../../domain/entities/savings_goal.dart';
import '../cubit/savings_cubit.dart';
import '../states/savings_state.dart';

class SavingsListPage extends StatelessWidget {
  const SavingsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SavingsCubit(
            getAllSavings: getIt(),
            getById: getIt(),
            createGoal: getIt(),
            updateGoal: getIt(),
            deleteGoal: getIt(),
          )..loadAll(),
      child: const _SavingsListView(),
    );
  }
}

class _SavingsListView extends StatelessWidget {
  const _SavingsListView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: Text(l10n.savingsTitle)),
      body: BlocBuilder<SavingsCubit, SavingsState>(
        builder: (context, state) {
          if (state is SavingsLoading) return const AppLoading();

          if (state is SavingsLoaded) {
            return RefreshIndicator(
              onRefresh: () => context.read<SavingsCubit>().loadAll(),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _buildSummaryHeader(context, state)),
                  SliverToBoxAdapter(child: _buildChart(context, state)),
                  if (state.goals.isEmpty)
                    SliverToBoxAdapter(
                      child: AppEmptyState(
                        title: l10n.savingsNoSavings,
                        subtitle: l10n.savingsNoSavingsDesc,
                        icon: Icons.savings_outlined,
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.base),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final goal = state.goals[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: AppSpacing.md),
                              child: _SavingsGoalCard(
                                goal: goal,
                                onTap: () => context
                                    .push(RouteNames.editSavingsPath(goal.id))
                                    .then((_) => context.read<SavingsCubit>().loadAll()),
                                onDelete: () async {
                                  final confirm = await _showDeleteConfirm(context);
                                  if (confirm == true && context.mounted) {
                                    context.read<SavingsCubit>().deleteGoal(goal.id);
                                    context.read<SavingsCubit>().loadAll();
                                  }
                                },
                              ),
                            );
                          },
                          childCount: state.goals.length,
                        ),
                      ),
                    ),
                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(RouteNames.addSavings).then((_) {
          context.read<SavingsCubit>().loadAll();
        }),
        icon: const Icon(Icons.add),
        label: Text(l10n.savingsAddSavings),
      ),
    );
  }

  Widget _buildSummaryHeader(BuildContext context, SavingsLoaded state) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.base),
      child: AppCard(
        gradient: AppColors.cardGradientSavings,
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.savingsTotalSavings,
              style: AppTypography.bodyMedium.copyWith(color: Colors.white.withValues(alpha: 0.8)),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              CurrencyFormatter.format(state.totalSavings),
              style: AppTypography.moneyLarge.copyWith(color: Colors.white),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.savingsTotalTarget,
                        style: AppTypography.labelSmall.copyWith(color: Colors.white.withValues(alpha: 0.7)),
                      ),
                      Text(
                        CurrencyFormatter.formatCompact(state.totalTarget),
                        style: AppTypography.labelMedium.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.savingsGoalName,
                        style: AppTypography.labelSmall.copyWith(color: Colors.white.withValues(alpha: 0.7)),
                      ),
                      Text(
                        '${state.goals.length} ${l10n.savingsActiveGoals}',
                        style: AppTypography.labelMedium.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChart(BuildContext context, SavingsLoaded state) {
    if (state.goals.isEmpty) return const SizedBox();
    final l10n = AppLocalizations.of(context)!;
    final textPrimary = Theme.of(context).colorScheme.onSurface;
    final textSecondary = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.base, vertical: AppSpacing.base),
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.base),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.savingsSavingsChart, style: AppTypography.titleMedium.copyWith(color: textPrimary)),
            const SizedBox(height: AppSpacing.base),
            SizedBox(
              height: 160,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 4,
                  centerSpaceRadius: 40,
                  sections: state.goals.take(5).map((goal) {
                    final percentage = state.totalSavings > 0
                        ? (goal.currentAmount / state.totalSavings * 100)
                        : 0.0;
                    return PieChartSectionData(
                      value: goal.currentAmount,
                      title: '${percentage.toStringAsFixed(0)}%',
                      titleStyle: AppTypography.labelSmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                      color: _getGoalColor(state.goals.indexOf(goal)),
                      radius: 55,
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.xs,
              children: state.goals.take(5).toList().asMap().entries.map((e) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: _getGoalColor(e.key),
                        borderRadius: AppRadius.borderXs,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      e.value.name,
                      style: AppTypography.labelSmall.copyWith(color: textSecondary),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Color _getGoalColor(int index) {
    const colors = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.income,
      AppColors.warning,
      AppColors.info,
    ];
    return colors[index % colors.length];
  }

  Future<bool?> _showDeleteConfirm(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.savingsDeleteConfirm),
        content: Text(l10n.savingsDeleteMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.commonDelete, style: const TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

class _SavingsGoalCard extends StatelessWidget {
  final SavingsGoal goal;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _SavingsGoalCard({
    required this.goal,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textPrimary = Theme.of(context).colorScheme.onSurface;
    final textSecondary = textPrimary.withValues(alpha: 0.6);
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: AppRadius.borderMd,
                ),
                child: const Icon(Icons.savings_outlined, color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(goal.name, style: AppTypography.titleSmall.copyWith(color: textPrimary)),
                    if (goal.bankName != null)
                      Text(
                        '${goal.bankName} · ${goal.accountType ?? l10n.savingsTitle}',
                        style: AppTypography.labelSmall.copyWith(color: textSecondary),
                      ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20),
                onPressed: onDelete,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.savingsCurrent, style: AppTypography.labelSmall.copyWith(color: textSecondary)),
                  Text(
                    CurrencyFormatter.format(goal.currentAmount),
                    style: AppTypography.moneySmall.copyWith(color: textPrimary, fontSize: 16),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(l10n.savingsTotalTarget, style: AppTypography.labelSmall.copyWith(color: textSecondary)),
                  Text(
                    CurrencyFormatter.format(goal.targetAmount),
                    style: AppTypography.moneySmall.copyWith(color: textSecondary, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: AppRadius.borderFull,
            child: LinearProgressIndicator(
              value: goal.progress,
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation<Color>(
                goal.isCompleted ? AppColors.success : AppColors.primary,
              ),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${goal.progressPercent.toStringAsFixed(1)}% • ${CurrencyFormatter.format(goal.remaining)} remaining',
            style: AppTypography.labelSmall.copyWith(color: textSecondary),
          ),
        ],
      ),
    );
  }
}
