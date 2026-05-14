import '../../../../core/foundation/base/use_case.dart';
import '../entities/savings_goal.dart';
import '../repositories/savings_repository.dart';

class CreateSavingsGoalUseCase extends UseCase<SavingsGoal, SavingsGoal> {
  final SavingsRepository repository;

  CreateSavingsGoalUseCase(this.repository);

  @override
  Future<SavingsGoal> call(SavingsGoal goal) => repository.create(goal);
}

