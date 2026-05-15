import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/note_item_table.dart';

part 'note_item_dao.g.dart';

@DriftAccessor(tables: [NoteItemTable])
class NoteItemDao extends DatabaseAccessor<AppDatabase>
    with _$NoteItemDaoMixin {
  NoteItemDao(super.db);

  Future<List<NoteItemTableData>> getAll() =>
      (select(noteItemTable)
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
          .get();

  Future<NoteItemTableData?> getById(int id) =>
      (select(noteItemTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> insertNote(NoteItemTableCompanion entry) =>
      into(noteItemTable).insert(entry);

  Future<bool> updateNote(NoteItemTableCompanion entry) =>
      update(noteItemTable).replace(entry);

  Future<int> deleteNote(int id) =>
      (delete(noteItemTable)..where((t) => t.id.equals(id))).go();
}

