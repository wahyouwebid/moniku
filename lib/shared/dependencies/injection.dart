import 'package:get_it/get_it.dart';
import '../../core/database/app_database.dart';
import '../../features/transaction/data/repositories/transaction_repository_impl.dart';
import '../../features/transaction/domain/repositories/transaction_repository.dart';
import '../../features/transaction/domain/usecases/get_all_transactions_use_case.dart';
import '../../features/transaction/domain/usecases/get_transactions_by_type_use_case.dart';
import '../../features/transaction/domain/usecases/get_transactions_by_date_range_use_case.dart';
import '../../features/transaction/domain/usecases/get_transaction_by_id_use_case.dart';
import '../../features/transaction/domain/usecases/create_transaction_use_case.dart';
import '../../features/transaction/domain/usecases/update_transaction_use_case.dart';
import '../../features/transaction/domain/usecases/delete_transaction_use_case.dart';
import '../../features/transaction/domain/usecases/get_total_by_type_use_case.dart';
import '../../features/savings/data/repositories/savings_repository_impl.dart';
import '../../features/savings/domain/repositories/savings_repository.dart';
import '../../features/savings/domain/usecases/get_all_savings_use_case.dart';
import '../../features/savings/domain/usecases/get_savings_goal_by_id_use_case.dart';
import '../../features/savings/domain/usecases/create_savings_goal_use_case.dart';
import '../../features/savings/domain/usecases/update_savings_goal_use_case.dart';
import '../../features/savings/domain/usecases/delete_savings_goal_use_case.dart';
import '../../features/savings/domain/usecases/get_total_savings_use_case.dart';

final getIt = GetIt.instance;

/// Wires up all dependencies following Dependency Inversion Principle.
/// High-level modules depend on abstractions (repositories / use cases),
/// not on concrete DB implementations.
Future<void> configureDependencies() async {
  // ── Database (Singleton) ──────────────────────────────────────────────────
  final db = AppDatabase();
  getIt.registerSingleton<AppDatabase>(db);

  // ── DAOs (Singleton — provided by AppDatabase) ────────────────────────────
  getIt.registerSingleton(db.transactionDao);
  getIt.registerSingleton(db.savingsGoalDao);

  // ── Repositories (abstraction ← implementation) ───────────────────────────
  getIt.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(getIt()),
  );
  getIt.registerLazySingleton<SavingsRepository>(
    () => SavingsRepositoryImpl(getIt()),
  );

  // ── Transaction Use Cases ─────────────────────────────────────────────────
  getIt.registerLazySingleton(
    () => GetAllTransactionsUseCase(getIt<TransactionRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetTransactionsByTypeUseCase(getIt<TransactionRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetTransactionsByDateRangeUseCase(getIt<TransactionRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetTransactionByIdUseCase(getIt<TransactionRepository>()),
  );
  getIt.registerLazySingleton(
    () => CreateTransactionUseCase(getIt<TransactionRepository>()),
  );
  getIt.registerLazySingleton(
    () => UpdateTransactionUseCase(getIt<TransactionRepository>()),
  );
  getIt.registerLazySingleton(
    () => DeleteTransactionUseCase(getIt<TransactionRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetTotalByTypeUseCase(getIt<TransactionRepository>()),
  );

  // ── Savings Use Cases ─────────────────────────────────────────────────────
  getIt.registerLazySingleton(
    () => GetAllSavingsUseCase(getIt<SavingsRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetSavingsGoalByIdUseCase(getIt<SavingsRepository>()),
  );
  getIt.registerLazySingleton(
    () => CreateSavingsGoalUseCase(getIt<SavingsRepository>()),
  );
  getIt.registerLazySingleton(
    () => UpdateSavingsGoalUseCase(getIt<SavingsRepository>()),
  );
  getIt.registerLazySingleton(
    () => DeleteSavingsGoalUseCase(getIt<SavingsRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetTotalSavingsUseCase(getIt<SavingsRepository>()),
  );
}

