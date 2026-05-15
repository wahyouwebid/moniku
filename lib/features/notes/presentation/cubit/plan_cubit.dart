import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/note_plan.dart';
import '../../domain/usecases/note_plan_use_cases.dart';
import '../states/plan_state.dart';

class PlanCubit extends Cubit<PlanState> {
  final GetAllPlansUseCase _getAll;
  final GetPlanByIdUseCase _getById;
  final CreatePlanUseCase _create;
  final UpdatePlanUseCase _update;
  final DeletePlanUseCase _delete;

  PlanCubit({
    required GetAllPlansUseCase getAll,
    required GetPlanByIdUseCase getById,
    required CreatePlanUseCase create,
    required UpdatePlanUseCase update,
    required DeletePlanUseCase delete,
  })  : _getAll = getAll,
        _getById = getById,
        _create = create,
        _update = update,
        _delete = delete,
        super(const PlanInitial());

  Future<void> loadAll() async {
    emit(const PlanLoading());
    try {
      final plans = await _getAll();
      emit(PlanLoaded(plans));
    } catch (e) {
      emit(PlanError(e.toString()));
    }
  }

  Future<void> addPlan(NotePlan plan) async {
    try {
      await _create(plan);
      emit(const PlanSaved());
    } catch (e) {
      emit(PlanError(e.toString()));
    }
  }

  Future<void> updatePlan(NotePlan plan) async {
    try {
      await _update(plan);
      emit(const PlanSaved());
    } catch (e) {
      emit(PlanError(e.toString()));
    }
  }

  Future<void> deletePlan(int id) async {
    try {
      await _delete(id);
      emit(const PlanDeleted());
    } catch (e) {
      emit(PlanError(e.toString()));
    }
  }

  Future<NotePlan?> getById(int id) => _getById(id);
}

