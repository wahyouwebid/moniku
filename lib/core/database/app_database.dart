import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'tables/transaction_table.dart';
import 'tables/savings_goal_table.dart';
import 'tables/note_link_table.dart';
import 'tables/note_item_table.dart';
import 'tables/note_plan_table.dart';
import 'daos/transaction_dao.dart';
import 'daos/savings_goal_dao.dart';
import 'daos/note_link_dao.dart';
import 'daos/note_item_dao.dart';
import 'daos/note_plan_dao.dart';

part 'app_database.g.dart';

/// Single source of truth for the local SQLite database.
/// Follows Single Responsibility: only manages schema & connections.
@DriftDatabase(
  tables: [TransactionTable, SavingsGoalTable, NoteLinkTable, NoteItemTable, NotePlanTable],
  daos: [TransactionDao, SavingsGoalDao, NoteLinkDao, NoteItemDao, NotePlanDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  /// Migration strategy — open for extension (OCP)
  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(noteLinkTable);
            await m.createTable(noteItemTable);
            await m.createTable(notePlanTable);
          }
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'moniku.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

