import '../../../../core/foundation/base/use_case.dart';
import '../repositories/savings_repository.dart';

class GetTotalSavingsUseCase extends UseCaseNoParams<double> {
  final SavingsRepository repository;

  GetTotalSavingsUseCase(this.repository);

  @override
  Future<double> call() => repository.getTotalSavings();
}

