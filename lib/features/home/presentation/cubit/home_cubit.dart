import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../transaction/domain/entities/transaction.dart';
import '../../../transaction/domain/usecases/get_all_transactions_use_case.dart';
import '../../../transaction/domain/usecases/get_transactions_by_date_range_use_case.dart';
import '../../../../shared/utils/formatters/date_formatter.dart';
import '../../../../shared/utils/transaction_calculator.dart';
import '../states/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetAllTransactionsUseCase _getAllTransactions;
  final GetTransactionsByDateRangeUseCase _getByDateRange;

  HomeCubit({
    required GetAllTransactionsUseCase getAllTransactions,
    required GetTransactionsByDateRangeUseCase getByDateRange,
  })  : _getAllTransactions = getAllTransactions,
        _getByDateRange = getByDateRange,
        super(const HomeState());

  Future<void> loadDashboard() async {
    emit(state.copyWith(isLoading: true));
    try {
      final now = DateTime.now();
      final startOfMonth = DateFormatter.startOfMonth(now);
      final endOfMonth = DateFormatter.endOfMonth(now);

      final allTransactions = await _getAllTransactions();
      final monthlyTransactions = await _getByDateRange(
        GetTransactionsByDateRangeParams(from: startOfMonth, to: endOfMonth),
      );

      final monthlyIncome = TransactionCalculator.sumByType(monthlyTransactions, TransactionType.income);
      final monthlyExpense = TransactionCalculator.sumByType(monthlyTransactions, TransactionType.expense);
      final totalBalance = TransactionCalculator.netBalance(allTransactions);

      // Build 6 month summaries
      final summaries = _buildMonthlySummaries(allTransactions, 6);

      emit(state.copyWith(
        isLoading: false,
        totalBalance: totalBalance,
        monthlyIncome: monthlyIncome,
        monthlyExpense: monthlyExpense,
        recentTransactions: allTransactions.take(10).toList(),
        monthlySummaries: summaries,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  List<MonthlySummary> _buildMonthlySummaries(
    List<Transaction> transactions,
    int months,
  ) {
    final now = DateTime.now();
    return List.generate(months, (i) {
      final date = DateTime(now.year, now.month - (months - 1 - i), 1);
      final monthly = TransactionCalculator.filterByMonth(transactions, date.year, date.month);
      return MonthlySummary(
        month: date.month,
        year: date.year,
        income: TransactionCalculator.sumByType(monthly, TransactionType.income),
        expense: TransactionCalculator.sumByType(monthly, TransactionType.expense),
      );
    });
  }
}
