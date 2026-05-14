import 'package:drift/drift.dart';

/// Drift table definition for savings goals.
class SavingsGoalTable extends Table {
  @override
  String get tableName => 'savings_goals';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 255)();
  RealColumn get targetAmount => real()();
  RealColumn get currentAmount => real()();
  DateTimeColumn get deadline => dateTime().nullable()();
  TextColumn get bankName => text().nullable()();
  TextColumn get accountType => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

