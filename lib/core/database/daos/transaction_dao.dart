import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/transaction_table.dart';

part 'transaction_dao.g.dart';

/// Data Access Object for [TransactionTable].
/// Follows ISP: only exposes transaction-related DB operations.
@DriftAccessor(tables: [TransactionTable])
class TransactionDao extends DatabaseAccessor<AppDatabase>
    with _$TransactionDaoMixin {
  TransactionDao(super.db);

  Future<List<TransactionTableData>> getAllSortedByDate() =>
      (select(transactionTable)
            ..orderBy([(t) => OrderingTerm.desc(t.date)]))
          .get();

  Future<List<TransactionTableData>> getByType(String type) =>
      (select(transactionTable)
            ..where((t) => t.type.equals(type))
            ..orderBy([(t) => OrderingTerm.desc(t.date)]))
          .get();

  Future<List<TransactionTableData>> getByDateRange(
    DateTime from,
    DateTime to,
  ) =>
      (select(transactionTable)
            ..where((t) => t.date.isBetweenValues(from, to))
            ..orderBy([(t) => OrderingTerm.desc(t.date)]))
          .get();

  Future<TransactionTableData?> getById(int id) =>
      (select(transactionTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insertTransaction(TransactionTableCompanion entry) =>
      into(transactionTable).insert(entry);

  Future<bool> updateTransaction(TransactionTableCompanion entry) =>
      update(transactionTable).replace(entry);

  Future<int> deleteTransaction(int id) =>
      (delete(transactionTable)..where((t) => t.id.equals(id))).go();
}

