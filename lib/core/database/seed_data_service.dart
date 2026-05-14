import 'package:moniku/features/savings/domain/entities/savings_goal.dart';
import 'package:moniku/features/savings/domain/repositories/savings_repository.dart';
import 'package:moniku/features/transaction/domain/entities/transaction.dart';
import 'package:moniku/features/transaction/domain/repositories/transaction_repository.dart';

class SeedDataService {
  final TransactionRepository _transactionRepository;
  final SavingsRepository _savingsRepository;

  SeedDataService(this._transactionRepository, this._savingsRepository);

  Future<void> seedIfEmpty() async {
    final transactions = await _transactionRepository.getAll();
    if (transactions.isEmpty) {
      await _seedTransactions();
    }

    final savings = await _savingsRepository.getAll();
    if (savings.isEmpty) {
      await _seedSavings();
    }
  }

  Future<void> _seedTransactions() async {
    final now = DateTime.now();
    final seedData = [
      Transaction(
        id: 0,
        title: 'Monthly Salary',
        amount: 8500000,
        type: TransactionType.income,
        category: TransactionCategory.salary,
        date: DateTime(now.year, now.month, 1),
        notes: 'Monthly salary',
        createdAt: now,
      ),
      Transaction(
        id: 0,
        title: 'Grocery Shopping',
        amount: 350000,
        type: TransactionType.expense,
        category: TransactionCategory.food,
        date: DateTime(now.year, now.month, 3),
        notes: 'Weekly groceries',
        createdAt: now,
      ),
      Transaction(
        id: 0,
        title: 'Electricity Bill',
        amount: 250000,
        type: TransactionType.expense,
        category: TransactionCategory.bills,
        date: DateTime(now.year, now.month, 5),
        notes: 'Monthly electricity',
        createdAt: now,
      ),
      Transaction(
        id: 0,
        title: 'Freelance Project',
        amount: 2000000,
        type: TransactionType.income,
        category: TransactionCategory.freelance,
        date: DateTime(now.year, now.month, 8),
        notes: 'Web development project',
        createdAt: now,
      ),
      Transaction(
        id: 0,
        title: 'Lunch',
        amount: 75000,
        type: TransactionType.expense,
        category: TransactionCategory.food,
        date: DateTime(now.year, now.month, 10),
        createdAt: now,
      ),
      Transaction(
        id: 0,
        title: 'Transportation',
        amount: 150000,
        type: TransactionType.expense,
        category: TransactionCategory.transport,
        date: DateTime(now.year, now.month, 12),
        notes: 'Monthly commute',
        createdAt: now,
      ),
      Transaction(
        id: 0,
        title: 'Online Shopping',
        amount: 450000,
        type: TransactionType.expense,
        category: TransactionCategory.shopping,
        date: DateTime(now.year, now.month, 14),
        notes: 'Clothes and accessories',
        createdAt: now,
      ),
      Transaction(
        id: 0,
        title: 'Bonus',
        amount: 1500000,
        type: TransactionType.income,
        category: TransactionCategory.bonus,
        date: DateTime(now.year, now.month, 15),
        notes: 'Performance bonus',
        createdAt: now,
      ),
      Transaction(
        id: 0,
        title: 'Netflix Subscription',
        amount: 54000,
        type: TransactionType.expense,
        category: TransactionCategory.entertainment,
        date: DateTime(now.year, now.month, 17),
        createdAt: now,
      ),
      Transaction(
        id: 0,
        title: 'Doctor Visit',
        amount: 200000,
        type: TransactionType.expense,
        category: TransactionCategory.health,
        date: DateTime(now.year, now.month, 20),
        createdAt: now,
      ),
    ];

    for (final transaction in seedData) {
      await _transactionRepository.create(transaction);
    }
  }

  Future<void> _seedSavings() async {
    final now = DateTime.now();
    final seedData = [
      SavingsGoal(
        id: 0,
        name: 'Emergency Fund',
        targetAmount: 50000000,
        currentAmount: 18500000,
        deadline: DateTime(now.year + 1, 12, 31),
        bankName: 'BCA',
        accountType: 'Tabungan',
        createdAt: now,
      ),
      SavingsGoal(
        id: 0,
        name: 'Vacation Fund',
        targetAmount: 15000000,
        currentAmount: 5000000,
        deadline: DateTime(now.year + 1, 6, 30),
        bankName: 'Mandiri',
        accountType: 'Tabungan',
        createdAt: now,
      ),
      SavingsGoal(
        id: 0,
        name: 'New Laptop',
        targetAmount: 20000000,
        currentAmount: 12000000,
        deadline: DateTime(now.year, 12, 31),
        bankName: 'BNI',
        accountType: 'Tabungan',
        createdAt: now,
      ),
    ];

    for (final goal in seedData) {
      await _savingsRepository.create(goal);
    }
  }
}

