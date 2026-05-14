import '../../../../core/foundation/base/use_case.dart';
import '../repositories/savings_repository.dart';

class DeleteSavingsGoalUseCase extends UseCase<void, int> {
  final SavingsRepository repository;

  DeleteSavingsGoalUseCase(this.repository);

  @override
  Future<void> call(int id) => repository.delete(id);
}

