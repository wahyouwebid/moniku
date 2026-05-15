import '../../../../core/database/daos/note_plan_dao.dart';
import '../../domain/entities/note_plan.dart';
import '../../domain/repositories/note_plan_repository.dart';
import '../mappers/note_plan_mapper.dart';

class NotePlanRepositoryImpl implements NotePlanRepository {
  final NotePlanDao _dao;

  NotePlanRepositoryImpl(this._dao);

  @override
  Future<List<NotePlan>> getAll() async {
    final rows = await _dao.getAll();
    return rows.map(NotePlanMapper.toEntity).toList();
  }

  @override
  Future<NotePlan?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : NotePlanMapper.toEntity(row);
  }

  @override
  Future<NotePlan> create(NotePlan plan) async {
    final companion = NotePlanMapper.toCompanion(plan);
    final id = await _dao.insertPlan(companion);
    return plan.copyWith(id: id);
  }

  @override
  Future<NotePlan> update(NotePlan plan) async {
    final companion = NotePlanMapper.toCompanion(plan);
    await _dao.updatePlan(companion);
    return plan;
  }

  @override
  Future<void> delete(int id) => _dao.deletePlan(id);
}

