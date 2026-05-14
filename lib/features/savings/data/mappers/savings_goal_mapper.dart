import 'package:drift/drift.dart';
import 'package:moniku/core/database/app_database.dart';
import '../../domain/entities/savings_goal.dart';

/// Mapper: converts between Drift row ↔ domain [SavingsGoal].
/// Follows SRP: only responsible for data transformation.
class SavingsGoalMapper {
  static SavingsGoal toEntity(SavingsGoalTableData row) {
    return SavingsGoal(
      id: row.id,
      name: row.name,
      targetAmount: row.targetAmount,
      currentAmount: row.currentAmount,
      deadline: row.deadline,
      bankName: row.bankName,
      accountType: row.accountType,
      createdAt: row.createdAt,
    );
  }

  static SavingsGoalTableCompanion toCompanion(SavingsGoal entity) {
    return SavingsGoalTableCompanion(
      id: entity.id == 0 ? const Value.absent() : Value(entity.id),
      name: Value(entity.name),
      targetAmount: Value(entity.targetAmount),
      currentAmount: Value(entity.currentAmount),
      deadline: Value(entity.deadline),
      bankName: Value(entity.bankName),
      accountType: Value(entity.accountType),
      createdAt: Value(entity.createdAt),
    );
  }
}

