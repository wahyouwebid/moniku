import '../entities/note_plan.dart';

abstract class NotePlanRepository {
  Future<List<NotePlan>> getAll();
  Future<NotePlan?> getById(int id);
  Future<NotePlan> create(NotePlan plan);
  Future<NotePlan> update(NotePlan plan);
  Future<void> delete(int id);
}

