import '../../../../core/foundation/base/use_case.dart';
import '../repositories/transaction_repository.dart';

class DeleteTransactionUseCase extends UseCase<void, int> {
  final TransactionRepository repository;

  DeleteTransactionUseCase(this.repository);

  @override
  Future<void> call(int id) => repository.delete(id);
}

