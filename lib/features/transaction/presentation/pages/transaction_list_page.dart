import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moniku/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/foundation/router/route_names.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../../../designsystem/components/states/app_states.dart';
import '../../../../designsystem/components/tiles/app_transaction_tile.dart';
import '../../../../shared/dependencies/injection.dart';
import '../../domain/entities/transaction.dart';
import '../cubit/transaction_cubit.dart';
import '../states/transaction_state.dart';

class TransactionListPage extends StatelessWidget {
  const TransactionListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TransactionCubit(
            getAllTransactions: getIt(),
            getByType: getIt(),
             getById: getIt(),
            createTransaction: getIt(),
            updateTransaction: getIt(),
            deleteTransaction: getIt(),
          )..loadAll(),
      child: const _TransactionListView(),
    );
  }
}

class _TransactionListView extends StatefulWidget {
  const _TransactionListView();

  @override
  State<_TransactionListView> createState() => _TransactionListViewState();
}

class _TransactionListViewState extends State<_TransactionListView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) return;
    final cubit = context.read<TransactionCubit>();
    switch (_tabController.index) {
      case 0:
        cubit.loadAll();
        break;
      case 1:
        cubit.loadByType(TransactionType.income);
        break;
      case 2:
        cubit.loadByType(TransactionType.expense);
        break;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(l10n.transactionTitle),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          indicatorSize: TabBarIndicatorSize.tab,
          tabs: [
            Tab(text: l10n.commonAll),
            Tab(text: l10n.transactionIncome),
            Tab(text: l10n.transactionExpense),
          ],
        ),
      ),
      body: BlocBuilder<TransactionCubit, TransactionState>(
        builder: (context, state) {
          if (state is TransactionLoading) {
            return const AppLoading();
          }

          if (state is TransactionError) {
            return AppEmptyState(
              title: l10n.commonError,
              subtitle: state.message,
              icon: Icons.error_outline,
            );
          }

          if (state is TransactionLoaded) {
            if (state.transactions.isEmpty) {
              return AppEmptyState(
                title: l10n.transactionNoTransactions,
                subtitle: l10n.transactionNoTransactionsDesc,
                icon: Icons.receipt_long_outlined,
              );
            }

            return RefreshIndicator(
              onRefresh: () => context.read<TransactionCubit>().loadAll(),
              child: ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.base),
                itemCount: state.transactions.length,
                separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final tx = state.transactions[index];
                  return Dismissible(
                    key: Key(tx.id.toString()),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: AppSpacing.base),
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        borderRadius: AppRadius.borderLg,
                      ),
                      child: const Icon(Icons.delete_outline, color: Colors.white),
                    ),
                    confirmDismiss: (_) async {
                      return await _showDeleteConfirm(context);
                    },
                    onDismissed: (_) {
                      context.read<TransactionCubit>().deleteTransaction(tx.id);
                    },
                    child: AppTransactionTile(
                      title: tx.title,
                      amount: tx.amount,
                      type: tx.type,
                      category: tx.category,
                      date: tx.date,
                      notes: tx.notes,
                      onTap: () =>
                          context.push(RouteNames.editTransactionPath(tx.id)).then((_) {
                        context.read<TransactionCubit>().loadAll();
                      }),
                    ),
                  );
                },
              ),
            );
          }

          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(RouteNames.addTransaction).then((_) {
          context.read<TransactionCubit>().loadAll();
        }),
        icon: const Icon(Icons.add),
        label: Text(l10n.commonAdd),
      ),
    );
  }

  Future<bool?> _showDeleteConfirm(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.transactionDeleteConfirm),
        content: Text(l10n.transactionDeleteMessage),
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
