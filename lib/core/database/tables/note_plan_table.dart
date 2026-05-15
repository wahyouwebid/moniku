import 'package:drift/drift.dart';

class NotePlanTable extends Table {
  @override
  String get tableName => 'note_plans';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 255)();
  DateTimeColumn get eventDate => dateTime()();
  TextColumn get location => text().nullable()();
  TextColumn get startTime => text()(); // HH:mm
  TextColumn get endTime => text()(); // HH:mm
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

