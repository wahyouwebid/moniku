import '../../../../core/foundation/base/use_case.dart';
import '../entities/note_plan.dart';
import '../repositories/note_plan_repository.dart';

class GetAllPlansUseCase extends UseCaseNoParams<List<NotePlan>> {
  final NotePlanRepository repository;
  GetAllPlansUseCase(this.repository);

  @override
  Future<List<NotePlan>> call() => repository.getAll();
}

class GetPlanByIdUseCase extends UseCase<NotePlan?, int> {
  final NotePlanRepository repository;
  GetPlanByIdUseCase(this.repository);

  @override
  Future<NotePlan?> call(int id) => repository.getById(id);
}

class CreatePlanUseCase extends UseCase<NotePlan, NotePlan> {
  final NotePlanRepository repository;
  CreatePlanUseCase(this.repository);

  @override
  Future<NotePlan> call(NotePlan plan) => repository.create(plan);
}

class UpdatePlanUseCase extends UseCase<NotePlan, NotePlan> {
  final NotePlanRepository repository;
  UpdatePlanUseCase(this.repository);

  @override
  Future<NotePlan> call(NotePlan plan) => repository.update(plan);
}

class DeletePlanUseCase extends UseCase<void, int> {
  final NotePlanRepository repository;
  DeletePlanUseCase(this.repository);

  @override
  Future<void> call(int id) => repository.delete(id);
}

