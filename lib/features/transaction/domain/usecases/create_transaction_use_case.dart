import '../../../../core/foundation/base/use_case.dart';
import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

class CreateTransactionUseCase extends UseCase<Transaction, Transaction> {
  final TransactionRepository repository;

  CreateTransactionUseCase(this.repository);

  @override
  Future<Transaction> call(Transaction transaction) =>
      repository.create(transaction);
}

