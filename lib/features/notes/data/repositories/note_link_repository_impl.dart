import '../../../../core/database/daos/note_link_dao.dart';
import '../../domain/entities/note_link.dart';
import '../../domain/repositories/note_link_repository.dart';
import '../mappers/note_link_mapper.dart';

class NoteLinkRepositoryImpl implements NoteLinkRepository {
  final NoteLinkDao _dao;

  NoteLinkRepositoryImpl(this._dao);

  @override
  Future<List<NoteLink>> getAll() async {
    final rows = await _dao.getAll();
    return rows.map(NoteLinkMapper.toEntity).toList();
  }

  @override
  Future<NoteLink?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : NoteLinkMapper.toEntity(row);
  }

  @override
  Future<NoteLink> create(NoteLink link) async {
    final companion = NoteLinkMapper.toCompanion(link);
    final id = await _dao.insertLink(companion);
    return link.copyWith(id: id);
  }

  @override
  Future<NoteLink> update(NoteLink link) async {
    final companion = NoteLinkMapper.toCompanion(link);
    await _dao.updateLink(companion);
    return link;
  }

  @override
  Future<void> delete(int id) => _dao.deleteLink(id);
}

