import '../../../../core/foundation/base/use_case.dart';
import '../entities/savings_goal.dart';
import '../repositories/savings_repository.dart';

class GetAllSavingsUseCase extends UseCaseNoParams<List<SavingsGoal>> {
  final SavingsRepository repository;

  GetAllSavingsUseCase(this.repository);

  @override
  Future<List<SavingsGoal>> call() => repository.getAll();
}

