import '../entities/transaction.dart';

abstract class TransactionRepository {
  Future<List<Transaction>> getAll();
  Future<List<Transaction>> getByType(TransactionType type);
  Future<List<Transaction>> getByDateRange(DateTime from, DateTime to);
  Future<Transaction?> getById(int id);
  Future<Transaction> create(Transaction transaction);
  Future<Transaction> update(Transaction transaction);
  Future<void> delete(int id);
  Future<double> getTotalByType(TransactionType type, {DateTime? from, DateTime? to});
}

