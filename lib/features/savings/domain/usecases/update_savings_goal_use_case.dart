import '../../../../core/foundation/base/use_case.dart';
import '../entities/savings_goal.dart';
import '../repositories/savings_repository.dart';

class UpdateSavingsGoalUseCase extends UseCase<SavingsGoal, SavingsGoal> {
  final SavingsRepository repository;

  UpdateSavingsGoalUseCase(this.repository);

  @override
  Future<SavingsGoal> call(SavingsGoal goal) => repository.update(goal);
}

