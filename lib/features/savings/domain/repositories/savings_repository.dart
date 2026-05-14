import '../entities/savings_goal.dart';

abstract class SavingsRepository {
  Future<List<SavingsGoal>> getAll();
  Future<SavingsGoal?> getById(int id);
  Future<SavingsGoal> create(SavingsGoal goal);
  Future<SavingsGoal> update(SavingsGoal goal);
  Future<void> delete(int id);
  Future<double> getTotalSavings();
}

