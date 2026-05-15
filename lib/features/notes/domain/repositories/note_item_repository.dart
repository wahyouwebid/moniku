import '../entities/note_item.dart';

abstract class NoteItemRepository {
  Future<List<NoteItem>> getAll();
  Future<NoteItem?> getById(int id);
  Future<NoteItem> create(NoteItem note);
  Future<NoteItem> update(NoteItem note);
  Future<void> delete(int id);
}

