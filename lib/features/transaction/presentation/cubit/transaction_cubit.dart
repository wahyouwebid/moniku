import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/usecases/create_transaction_use_case.dart';
import '../../domain/usecases/delete_transaction_use_case.dart';
import '../../domain/usecases/get_all_transactions_use_case.dart';
import '../../domain/usecases/get_transaction_by_id_use_case.dart';
import '../../domain/usecases/get_transactions_by_type_use_case.dart';
import '../../domain/usecases/update_transaction_use_case.dart';
import '../states/transaction_state.dart';

class TransactionCubit extends Cubit<TransactionState> {
  final GetAllTransactionsUseCase _getAllTransactions;
  final GetTransactionsByTypeUseCase _getByType;
  final GetTransactionByIdUseCase _getById;
  final CreateTransactionUseCase _createTransaction;
  final UpdateTransactionUseCase _updateTransaction;
  final DeleteTransactionUseCase _deleteTransaction;

  TransactionCubit({
    required GetAllTransactionsUseCase getAllTransactions,
    required GetTransactionsByTypeUseCase getByType,
    required GetTransactionByIdUseCase getById,
    required CreateTransactionUseCase createTransaction,
    required UpdateTransactionUseCase updateTransaction,
    required DeleteTransactionUseCase deleteTransaction,
  })  : _getAllTransactions = getAllTransactions,
        _getByType = getByType,
        _getById = getById,
        _createTransaction = createTransaction,
        _updateTransaction = updateTransaction,
        _deleteTransaction = deleteTransaction,
        super(const TransactionInitial());

  Future<void> loadAll() async {
    emit(const TransactionLoading());
    try {
      final transactions = await _getAllTransactions();
      emit(TransactionLoaded(transactions: transactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> loadByType(TransactionType type) async {
    emit(const TransactionLoading());
    try {
      final transactions =
          await _getByType(GetTransactionsByTypeParams(type));
      emit(TransactionLoaded(transactions: transactions, filterType: type));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> loadById(int id) async {
    emit(const TransactionLoading());
    try {
      final transaction = await _getById(id);
      if (transaction != null) {
        emit(TransactionDetailLoaded(transaction));
      } else {
        emit(const TransactionError('Transaction not found'));
      }
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> addTransaction(Transaction transaction) async {
    try {
      await _createTransaction(transaction);
      emit(const TransactionSaved());
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> updateTransaction(Transaction transaction) async {
    try {
      await _updateTransaction(transaction);
      emit(const TransactionSaved());
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> deleteTransaction(int id) async {
    try {
      await _deleteTransaction(id);
      emit(const TransactionDeleted());
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }
}
