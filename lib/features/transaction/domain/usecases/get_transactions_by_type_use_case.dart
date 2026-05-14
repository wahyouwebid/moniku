import '../../../../core/foundation/base/use_case.dart';
import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

class GetTransactionsByTypeParams {
  final TransactionType type;
  const GetTransactionsByTypeParams(this.type);
}

class GetTransactionsByTypeUseCase
    extends UseCase<List<Transaction>, GetTransactionsByTypeParams> {
  final TransactionRepository repository;

  GetTransactionsByTypeUseCase(this.repository);

  @override
  Future<List<Transaction>> call(GetTransactionsByTypeParams params) =>
      repository.getByType(params.type);
}

