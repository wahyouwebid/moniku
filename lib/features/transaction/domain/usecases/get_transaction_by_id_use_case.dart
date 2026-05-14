import '../../../../core/foundation/base/use_case.dart';
import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

class GetTransactionByIdUseCase extends UseCase<Transaction?, int> {
  final TransactionRepository repository;

  GetTransactionByIdUseCase(this.repository);

  @override
  Future<Transaction?> call(int id) => repository.getById(id);
}

