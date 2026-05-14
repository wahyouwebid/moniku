import 'package:equatable/equatable.dart';
import '../../../transaction/domain/entities/transaction.dart';

class HomeState extends Equatable {
  final bool isLoading;
  final double totalBalance;
  final double monthlyIncome;
  final double monthlyExpense;
  final List<Transaction> recentTransactions;
  final List<MonthlySummary> monthlySummaries;
  final String? error;

  const HomeState({
    this.isLoading = false,
    this.totalBalance = 0,
    this.monthlyIncome = 0,
    this.monthlyExpense = 0,
    this.recentTransactions = const [],
    this.monthlySummaries = const [],
    this.error,
  });

  HomeState copyWith({
    bool? isLoading,
    double? totalBalance,
    double? monthlyIncome,
    double? monthlyExpense,
    List<Transaction>? recentTransactions,
    List<MonthlySummary>? monthlySummaries,
    String? error,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      totalBalance: totalBalance ?? this.totalBalance,
      monthlyIncome: monthlyIncome ?? this.monthlyIncome,
      monthlyExpense: monthlyExpense ?? this.monthlyExpense,
      recentTransactions: recentTransactions ?? this.recentTransactions,
      monthlySummaries: monthlySummaries ?? this.monthlySummaries,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        totalBalance,
        monthlyIncome,
        monthlyExpense,
        recentTransactions,
        monthlySummaries,
        error,
      ];
}

class MonthlySummary extends Equatable {
  final int month;
  final int year;
  final double income;
  final double expense;

  const MonthlySummary({
    required this.month,
    required this.year,
    required this.income,
    required this.expense,
  });

  double get net => income - expense;

  @override
  List<Object?> get props => [month, year, income, expense];
}

