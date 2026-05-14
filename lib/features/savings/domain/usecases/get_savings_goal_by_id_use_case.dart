import '../../../../core/foundation/base/use_case.dart';
import '../entities/savings_goal.dart';
import '../repositories/savings_repository.dart';

class GetSavingsGoalByIdUseCase extends UseCase<SavingsGoal?, int> {
  final SavingsRepository repository;

  GetSavingsGoalByIdUseCase(this.repository);

  @override
  Future<SavingsGoal?> call(int id) => repository.getById(id);
}

