import '../entities/note_link.dart';

abstract class NoteLinkRepository {
  Future<List<NoteLink>> getAll();
  Future<NoteLink?> getById(int id);
  Future<NoteLink> create(NoteLink link);
  Future<NoteLink> update(NoteLink link);
  Future<void> delete(int id);
}

