import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moniku/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/foundation/router/route_names.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../../../designsystem/components/cards/app_card.dart';
import '../../../../designsystem/components/states/app_states.dart';
import '../../../../designsystem/components/tiles/app_transaction_tile.dart';
import '../../../../shared/dependencies/injection.dart';
import '../../../../shared/utils/formatters/currency_formatter.dart';
import '../../presentation/cubit/home_cubit.dart';
import '../../presentation/states/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(
            getAllTransactions: getIt(),
            getByDateRange: getIt(),
          )..loadDashboard(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.isLoading && state.recentTransactions.isEmpty) {
          return const AppLoading();
        }

        return SafeArea(
          bottom: false,
          child: RefreshIndicator(
          onRefresh: () => context.read<HomeCubit>().loadDashboard(),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _buildHeader(context, state)),
              SliverToBoxAdapter(child: _buildBalanceCard(context, state)),
              if (state.recentTransactions.isNotEmpty) ...[
                SliverToBoxAdapter(child: _buildSummaryCards(context, state)),
                SliverToBoxAdapter(child: _buildChart(context, state)),
              ],
              SliverToBoxAdapter(child: _buildRecentHeader(context)),
              if (state.recentTransactions.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: AppEmptyState(
                    title: AppLocalizations.of(context)!.homeNoTransactions,
                    subtitle: AppLocalizations.of(context)!.homeStartAdding,
                    icon: Icons.receipt_long_outlined,
                    action: FilledButton.icon(
                      onPressed: () => context.push(RouteNames.addTransaction).then(
                            (_) => context.read<HomeCubit>().loadDashboard(),
                          ),
                      icon: const Icon(Icons.add),
                      label: Text(AppLocalizations.of(context)!.transactionAddTransaction),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.base),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final tx = state.recentTransactions[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                          child: AppTransactionTile(
                            title: tx.title,
                            amount: tx.amount,
                            type: tx.type,
                            category: tx.category,
                            date: tx.date,
                            notes: tx.notes,
                            onTap: () => context.push(RouteNames.editTransactionPath(tx.id)),
                          ),
                        );
                      },
                      childCount: state.recentTransactions.length,
                    ),
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
            ],
          ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, HomeState state) {
    final l10n = AppLocalizations.of(context)!;
    final hour = DateTime.now().hour;
    String greeting;
    if (hour < 12) {
      greeting = l10n.homeGreetingMorning;
    } else if (hour < 17) {
      greeting = l10n.homeGreetingAfternoon;
    } else {
      greeting = l10n.homeGreetingEvening;
    }

    final textPrimary = Theme.of(context).colorScheme.onSurface;
    final textSecondary = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.base, AppSpacing.xl, AppSpacing.base, AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(greeting, style: AppTypography.bodyMedium.copyWith(color: textSecondary)),
                Text(
                  AppLocalizations.of(context)!.homeWelcome,
                  style: AppTypography.headlineSmall.copyWith(
                    color: textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: AppRadius.borderMd,
            ),
            child: const Icon(Icons.notifications_outlined, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard(BuildContext context, HomeState state) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.base, vertical: AppSpacing.sm),
      child: AppCard(
        gradient: AppColors.cardGradientPrimary,
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.homeTotalBalance,
              style: AppTypography.bodyMedium.copyWith(color: Colors.white.withValues(alpha: 0.8)),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              CurrencyFormatter.format(state.totalBalance),
              style: AppTypography.moneyLarge.copyWith(color: Colors.white),
            ),
            const SizedBox(height: AppSpacing.base),
            Row(
              children: [
                _buildBalanceChip(
                  icon: Icons.arrow_downward_rounded,
                  label: l10n.transactionIncome,
                  value: CurrencyFormatter.formatCompact(state.monthlyIncome),
                  color: AppColors.income,
                ),
                const SizedBox(width: AppSpacing.md),
                _buildBalanceChip(
                  icon: Icons.arrow_upward_rounded,
                  label: l10n.transactionExpense,
                  value: CurrencyFormatter.formatCompact(state.monthlyExpense),
                  color: AppColors.expense,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceChip({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: AppRadius.borderLg,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                borderRadius: AppRadius.borderSm,
              ),
              child: Icon(icon, color: color, size: 14),
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTypography.labelSmall.copyWith(
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                  Text(
                    value,
                    style: AppTypography.labelMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards(BuildContext context, HomeState state) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.base, vertical: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: _buildSummaryCard(
              title: l10n.transactionIncome,
              amount: state.monthlyIncome,
              icon: Icons.trending_up_rounded,
              color: AppColors.income,
              gradient: AppColors.cardGradientIncome,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: _buildSummaryCard(
              title: l10n.transactionExpense,
              amount: state.monthlyExpense,
              icon: Icons.trending_down_rounded,
              color: AppColors.expense,
              gradient: AppColors.cardGradientExpense,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required double amount,
    required IconData icon,
    required Color color,
    required List<Color> gradient,
  }) {
    return AppCard(
      gradient: gradient,
      padding: const EdgeInsets.all(AppSpacing.base),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: AppRadius.borderSm,
                ),
                child: Icon(icon, color: Colors.white, size: 16),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            title,
            style: AppTypography.labelSmall.copyWith(
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            CurrencyFormatter.formatCompact(amount),
            style: AppTypography.moneySmall.copyWith(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChart(BuildContext context, HomeState state) {
    if (state.monthlySummaries.isEmpty) return const SizedBox();

    final l10n = AppLocalizations.of(context)!;
    final textPrimary = Theme.of(context).colorScheme.onSurface;
    final textSecondary = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    final dividerColor = Theme.of(context).dividerColor;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.base),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.homeMonthlyOverview, style: AppTypography.titleMedium.copyWith(color: textPrimary)),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                _buildChartLegend(color: AppColors.income, label: l10n.transactionIncome, textColor: textSecondary),
                const SizedBox(width: AppSpacing.base),
                _buildChartLegend(color: AppColors.expense, label: l10n.transactionExpense, textColor: textSecondary),
              ],
            ),
            const SizedBox(height: AppSpacing.base),
            SizedBox(
              height: 180,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: state.monthlySummaries
                          .map((s) => s.income > s.expense ? s.income : s.expense)
                          .fold(0.0, (a, b) => a > b ? a : b) *
                      1.2,
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) => textPrimary,
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          CurrencyFormatter.formatCompact(rod.toY),
                          AppTypography.labelSmall.copyWith(color: Colors.white),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= state.monthlySummaries.length) {
                            return const SizedBox();
                          }
                          final summary = state.monthlySummaries[idx];
                          return Text(
                            DateFormat('MMM').format(DateTime(summary.year, summary.month)),
                            style: AppTypography.labelSmall.copyWith(color: textSecondary),
                          );
                        },
                      ),
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) => FlLine(
                      color: dividerColor,
                      strokeWidth: 1,
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: state.monthlySummaries.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final summary = entry.value;
                    return BarChartGroupData(
                      x: idx,
                      barRods: [
                        BarChartRodData(
                          toY: summary.income,
                          color: AppColors.income,
                          width: 10,
                          borderRadius: AppRadius.borderXs,
                        ),
                        BarChartRodData(
                          toY: summary.expense,
                          color: AppColors.expense,
                          width: 10,
                          borderRadius: AppRadius.borderXs,
                        ),
                      ],
                      barsSpace: 4,
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartLegend({required Color color, required String label, required Color textColor}) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: AppRadius.borderXs,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: AppTypography.labelSmall.copyWith(color: textColor),
        ),
      ],
    );
  }

  Widget _buildRecentHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textPrimary = Theme.of(context).colorScheme.onSurface;
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.base, AppSpacing.sm, AppSpacing.base, AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l10n.homeRecentTransactions, style: AppTypography.titleMedium.copyWith(color: textPrimary)),
          TextButton(
            onPressed: () => context.go(RouteNames.transaction),
            child: Text(l10n.homeSeeAll, style: AppTypography.labelMedium.copyWith(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}

