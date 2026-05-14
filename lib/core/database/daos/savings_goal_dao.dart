import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/savings_goal_table.dart';

part 'savings_goal_dao.g.dart';

/// Data Access Object for [SavingsGoalTable].
/// Follows ISP: only exposes savings-related DB operations.
@DriftAccessor(tables: [SavingsGoalTable])
class SavingsGoalDao extends DatabaseAccessor<AppDatabase>
    with _$SavingsGoalDaoMixin {
  SavingsGoalDao(super.db);

  Future<List<SavingsGoalTableData>> getAllSortedByCreated() =>
      (select(savingsGoalTable)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<SavingsGoalTableData?> getById(int id) =>
      (select(savingsGoalTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insertGoal(SavingsGoalTableCompanion entry) =>
      into(savingsGoalTable).insert(entry);

  Future<bool> updateGoal(SavingsGoalTableCompanion entry) =>
      update(savingsGoalTable).replace(entry);

  Future<int> deleteGoal(int id) =>
      (delete(savingsGoalTable)..where((t) => t.id.equals(id))).go();
}

