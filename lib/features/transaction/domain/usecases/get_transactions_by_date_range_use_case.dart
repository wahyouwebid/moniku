import '../../../../core/foundation/base/use_case.dart';
import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

class GetTransactionsByDateRangeParams {
  final DateTime from;
  final DateTime to;
  const GetTransactionsByDateRangeParams({required this.from, required this.to});
}

class GetTransactionsByDateRangeUseCase
    extends UseCase<List<Transaction>, GetTransactionsByDateRangeParams> {
  final TransactionRepository repository;

  GetTransactionsByDateRangeUseCase(this.repository);

  @override
  Future<List<Transaction>> call(GetTransactionsByDateRangeParams params) =>
      repository.getByDateRange(params.from, params.to);
}

