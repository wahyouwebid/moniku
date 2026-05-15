import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/note_plan_table.dart';

part 'note_plan_dao.g.dart';

@DriftAccessor(tables: [NotePlanTable])
class NotePlanDao extends DatabaseAccessor<AppDatabase>
    with _$NotePlanDaoMixin {
  NotePlanDao(super.db);

  Future<List<NotePlanTableData>> getAll() =>
      (select(notePlanTable)
            ..orderBy([(t) => OrderingTerm.asc(t.eventDate)]))
          .get();

  Future<NotePlanTableData?> getById(int id) =>
      (select(notePlanTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> insertPlan(NotePlanTableCompanion entry) =>
      into(notePlanTable).insert(entry);

  Future<bool> updatePlan(NotePlanTableCompanion entry) =>
      update(notePlanTable).replace(entry);

  Future<int> deletePlan(int id) =>
      (delete(notePlanTable)..where((t) => t.id.equals(id))).go();
}

