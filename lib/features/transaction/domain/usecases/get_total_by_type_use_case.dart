import '../../../../core/foundation/base/use_case.dart';
import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

class GetTotalByTypeParams {
  final TransactionType type;
  final DateTime? from;
  final DateTime? to;

  const GetTotalByTypeParams({required this.type, this.from, this.to});
}

class GetTotalByTypeUseCase extends UseCase<double, GetTotalByTypeParams> {
  final TransactionRepository repository;

  GetTotalByTypeUseCase(this.repository);

  @override
  Future<double> call(GetTotalByTypeParams params) =>
      repository.getTotalByType(params.type, from: params.from, to: params.to);
}

