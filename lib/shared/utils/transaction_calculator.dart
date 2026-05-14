import '../../features/transaction/domain/entities/transaction.dart';

class TransactionCalculator {
  TransactionCalculator._();

  /// Sums [amount] for all transactions matching the given [type].
  static double sumByType(
    List<Transaction> transactions,
    TransactionType type,
  ) {
    return transactions
        .where((t) => t.type == type)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  /// Returns net balance: total income − total expense.
  static double netBalance(List<Transaction> transactions) {
    return sumByType(transactions, TransactionType.income) -
        sumByType(transactions, TransactionType.expense);
  }

  /// Filters transactions that belong to [year] and [month].
  static List<Transaction> filterByMonth(
    List<Transaction> transactions,
    int year,
    int month,
  ) {
    return transactions
        .where((t) => t.date.year == year && t.date.month == month)
        .toList();
  }
}

