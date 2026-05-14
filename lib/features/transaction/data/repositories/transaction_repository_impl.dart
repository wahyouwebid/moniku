import '../../../../core/database/daos/transaction_dao.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../mappers/transaction_mapper.dart';

/// Concrete implementation of [TransactionRepository] backed by Drift.
/// Follows DIP: depends on DAO abstraction, not on DB details.
class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionDao _dao;

  TransactionRepositoryImpl(this._dao);

  @override
  Future<List<Transaction>> getAll() async {
    final rows = await _dao.getAllSortedByDate();
    return rows.map(TransactionMapper.toEntity).toList();
  }

  @override
  Future<List<Transaction>> getByType(TransactionType type) async {
    final rows = await _dao.getByType(type.name);
    return rows.map(TransactionMapper.toEntity).toList();
  }

  @override
  Future<List<Transaction>> getByDateRange(DateTime from, DateTime to) async {
    final rows = await _dao.getByDateRange(from, to);
    return rows.map(TransactionMapper.toEntity).toList();
  }

  @override
  Future<Transaction?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : TransactionMapper.toEntity(row);
  }

  @override
  Future<Transaction> create(Transaction transaction) async {
    final companion = TransactionMapper.toCompanion(transaction);
    final id = await _dao.insertTransaction(companion);
    return transaction.copyWith(id: id);
  }

  @override
  Future<Transaction> update(Transaction transaction) async {
    final companion = TransactionMapper.toCompanion(transaction);
    await _dao.updateTransaction(companion);
    return transaction;
  }

  @override
  Future<void> delete(int id) => _dao.deleteTransaction(id);

  @override
  Future<double> getTotalByType(
    TransactionType type, {
    DateTime? from,
    DateTime? to,
  }) async {
    final transactions = from != null && to != null
        ? await getByDateRange(from, to)
        : await getAll();
    return transactions
        .where((t) => t.type == type)
        .fold<double>(0.0, (sum, t) => sum + t.amount);
  }
}

