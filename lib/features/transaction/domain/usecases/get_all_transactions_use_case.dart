import '../../../../core/foundation/base/use_case.dart';
import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

class GetAllTransactionsUseCase extends UseCaseNoParams<List<Transaction>> {
  final TransactionRepository repository;

  GetAllTransactionsUseCase(this.repository);

  @override
  Future<List<Transaction>> call() => repository.getAll();
}

