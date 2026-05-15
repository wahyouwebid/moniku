import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../../domain/entities/note_link.dart';

class NoteLinkMapper {
  static NoteLink toEntity(NoteLinkTableData row) {
    return NoteLink(
      id: row.id,
      title: row.title,
      url: row.url,
      description: row.description,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static NoteLinkTableCompanion toCompanion(NoteLink entity) {
    return NoteLinkTableCompanion(
      id: entity.id == 0 ? const Value.absent() : Value(entity.id),
      title: Value(entity.title),
      url: Value(entity.url),
      description: Value(entity.description),
      createdAt: Value(entity.createdAt),
      updatedAt: Value(entity.updatedAt),
    );
  }
}

