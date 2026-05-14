import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/tables/transaction_table.dart';
import '../../domain/entities/transaction.dart';

/// Mapper: converts between Drift row ↔ domain [Transaction].
/// Follows SRP: only responsible for data transformation.
class TransactionMapper {
  static Transaction toEntity(TransactionTableData row) {
    return Transaction(
      id: row.id,
      title: row.title,
      amount: row.amount,
      type: _typeFromString(row.type),
      category: _categoryFromString(row.category),
      date: row.date,
      notes: row.notes,
      createdAt: row.createdAt,
    );
  }

  static TransactionTableCompanion toCompanion(Transaction entity) {
    return TransactionTableCompanion(
      id: entity.id == 0 ? const Value.absent() : Value(entity.id),
      title: Value(entity.title),
      amount: Value(entity.amount),
      type: Value(_typeToString(entity.type)),
      category: Value(_categoryToString(entity.category)),
      date: Value(entity.date),
      notes: Value(entity.notes),
      createdAt: Value(entity.createdAt),
    );
  }

  static TransactionType _typeFromString(String value) {
    return TransactionType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TransactionType.expense,
    );
  }

  static String _typeToString(TransactionType type) => type.name;

  static TransactionCategory _categoryFromString(String value) {
    return TransactionCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TransactionCategory.other,
    );
  }

  static String _categoryToString(TransactionCategory category) =>
      category.name;
}

