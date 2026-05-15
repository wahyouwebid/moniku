import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/note_link_table.dart';

part 'note_link_dao.g.dart';

@DriftAccessor(tables: [NoteLinkTable])
class NoteLinkDao extends DatabaseAccessor<AppDatabase>
    with _$NoteLinkDaoMixin {
  NoteLinkDao(super.db);

  Future<List<NoteLinkTableData>> getAll() =>
      (select(noteLinkTable)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<NoteLinkTableData?> getById(int id) =>
      (select(noteLinkTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> insertLink(NoteLinkTableCompanion entry) =>
      into(noteLinkTable).insert(entry);

  Future<bool> updateLink(NoteLinkTableCompanion entry) =>
      update(noteLinkTable).replace(entry);

  Future<int> deleteLink(int id) =>
      (delete(noteLinkTable)..where((t) => t.id.equals(id))).go();
}

