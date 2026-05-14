import '../../../../core/database/daos/savings_goal_dao.dart';
import '../../domain/entities/savings_goal.dart';
import '../../domain/repositories/savings_repository.dart';
import '../mappers/savings_goal_mapper.dart';

/// Concrete implementation of [SavingsRepository] backed by Drift.
/// Follows DIP: depends on DAO abstraction, not on DB details.
class SavingsRepositoryImpl implements SavingsRepository {
  final SavingsGoalDao _dao;

  SavingsRepositoryImpl(this._dao);

  @override
  Future<List<SavingsGoal>> getAll() async {
    final rows = await _dao.getAllSortedByCreated();
    return rows.map(SavingsGoalMapper.toEntity).toList();
  }

  @override
  Future<SavingsGoal?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : SavingsGoalMapper.toEntity(row);
  }

  @override
  Future<SavingsGoal> create(SavingsGoal goal) async {
    final companion = SavingsGoalMapper.toCompanion(goal);
    final id = await _dao.insertGoal(companion);
    return goal.copyWith(id: id);
  }

  @override
  Future<SavingsGoal> update(SavingsGoal goal) async {
    final companion = SavingsGoalMapper.toCompanion(goal);
    await _dao.updateGoal(companion);
    return goal;
  }

  @override
  Future<void> delete(int id) => _dao.deleteGoal(id);

  @override
  Future<double> getTotalSavings() async {
    final goals = await getAll();
    return goals.fold<double>(0.0, (sum, g) => sum + g.currentAmount);
  }
}

