import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../../domain/entities/note_item.dart';

class NoteItemMapper {
  static NoteItem toEntity(NoteItemTableData row) {
    return NoteItem(
      id: row.id,
      title: row.title,
      content: row.content,
      imagePath: row.imagePath,
      colorIndex: row.colorIndex,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static NoteItemTableCompanion toCompanion(NoteItem entity) {
    return NoteItemTableCompanion(
      id: entity.id == 0 ? const Value.absent() : Value(entity.id),
      title: Value(entity.title),
      content: Value(entity.content),
      imagePath: Value(entity.imagePath),
      colorIndex: Value(entity.colorIndex),
      createdAt: Value(entity.createdAt),
      updatedAt: Value(entity.updatedAt),
    );
  }
}

