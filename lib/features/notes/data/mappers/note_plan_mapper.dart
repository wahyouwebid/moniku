import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../../domain/entities/note_plan.dart';

class NotePlanMapper {
  static NotePlan toEntity(NotePlanTableData row) {
    return NotePlan(
      id: row.id,
      title: row.title,
      eventDate: row.eventDate,
      location: row.location,
      startTime: row.startTime,
      endTime: row.endTime,
      notes: row.notes,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static NotePlanTableCompanion toCompanion(NotePlan entity) {
    return NotePlanTableCompanion(
      id: entity.id == 0 ? const Value.absent() : Value(entity.id),
      title: Value(entity.title),
      eventDate: Value(entity.eventDate),
      location: Value(entity.location),
      startTime: Value(entity.startTime),
      endTime: Value(entity.endTime),
      notes: Value(entity.notes),
      createdAt: Value(entity.createdAt),
      updatedAt: Value(entity.updatedAt),
    );
  }
}

