import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'tables/transaction_table.dart';
import 'tables/savings_goal_table.dart';
import 'daos/transaction_dao.dart';
import 'daos/savings_goal_dao.dart';

part 'app_database.g.dart';

/// Single source of truth for the local SQLite database.
/// Follows Single Responsibility: only manages schema & connections.
@DriftDatabase(
  tables: [TransactionTable, SavingsGoalTable],
  daos: [TransactionDao, SavingsGoalDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  /// Migration strategy — open for extension (OCP)
  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {},
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'moniku.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

