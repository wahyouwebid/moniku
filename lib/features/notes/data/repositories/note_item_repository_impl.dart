import '../../../../core/database/daos/note_item_dao.dart';
import '../../domain/entities/note_item.dart';
import '../../domain/repositories/note_item_repository.dart';
import '../mappers/note_item_mapper.dart';

class NoteItemRepositoryImpl implements NoteItemRepository {
  final NoteItemDao _dao;

  NoteItemRepositoryImpl(this._dao);

  @override
  Future<List<NoteItem>> getAll() async {
    final rows = await _dao.getAll();
    return rows.map(NoteItemMapper.toEntity).toList();
  }

  @override
  Future<NoteItem?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : NoteItemMapper.toEntity(row);
  }

  @override
  Future<NoteItem> create(NoteItem note) async {
    final companion = NoteItemMapper.toCompanion(note);
    final id = await _dao.insertNote(companion);
    return note.copyWith(id: id);
  }

  @override
  Future<NoteItem> update(NoteItem note) async {
    final companion = NoteItemMapper.toCompanion(note);
    await _dao.updateNote(companion);
    return note;
  }

  @override
  Future<void> delete(int id) => _dao.deleteNote(id);
}

