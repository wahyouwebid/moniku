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
import '../../features/notes/data/repositories/note_link_repository_impl.dart';
import '../../features/notes/data/repositories/note_item_repository_impl.dart';
import '../../features/notes/data/repositories/note_plan_repository_impl.dart';
import '../../features/notes/domain/repositories/note_link_repository.dart';
import '../../features/notes/domain/repositories/note_item_repository.dart';
import '../../features/notes/domain/repositories/note_plan_repository.dart';
import '../../features/notes/domain/usecases/note_link_use_cases.dart';
import '../../features/notes/domain/usecases/note_item_use_cases.dart';
import '../../features/notes/domain/usecases/note_plan_use_cases.dart';

final getIt = GetIt.instance;

/// Wires up all dependencies following Dependency Inversion Principle.
Future<void> configureDependencies() async {
  // ── Database (Singleton) ──────────────────────────────────────────────────
  final db = AppDatabase();
  getIt.registerSingleton<AppDatabase>(db);

  // ── DAOs (Singleton — provided by AppDatabase) ────────────────────────────
  getIt.registerSingleton(db.transactionDao);
  getIt.registerSingleton(db.savingsGoalDao);
  getIt.registerSingleton(db.noteLinkDao);
  getIt.registerSingleton(db.noteItemDao);
  getIt.registerSingleton(db.notePlanDao);

  // ── Repositories (abstraction ← implementation) ───────────────────────────
  getIt.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(getIt()),
  );
  getIt.registerLazySingleton<SavingsRepository>(
    () => SavingsRepositoryImpl(getIt()),
  );
  getIt.registerLazySingleton<NoteLinkRepository>(
    () => NoteLinkRepositoryImpl(getIt()),
  );
  getIt.registerLazySingleton<NoteItemRepository>(
    () => NoteItemRepositoryImpl(getIt()),
  );
  getIt.registerLazySingleton<NotePlanRepository>(
    () => NotePlanRepositoryImpl(getIt()),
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

  // ── Notes – Link Use Cases ────────────────────────────────────────────────
  getIt.registerLazySingleton(() => GetAllLinksUseCase(getIt<NoteLinkRepository>()));
  getIt.registerLazySingleton(() => GetLinkByIdUseCase(getIt<NoteLinkRepository>()));
  getIt.registerLazySingleton(() => CreateLinkUseCase(getIt<NoteLinkRepository>()));
  getIt.registerLazySingleton(() => UpdateLinkUseCase(getIt<NoteLinkRepository>()));
  getIt.registerLazySingleton(() => DeleteLinkUseCase(getIt<NoteLinkRepository>()));

  // ── Notes – Note Use Cases ────────────────────────────────────────────────
  getIt.registerLazySingleton(() => GetAllNotesUseCase(getIt<NoteItemRepository>()));
  getIt.registerLazySingleton(() => GetNoteByIdUseCase(getIt<NoteItemRepository>()));
  getIt.registerLazySingleton(() => CreateNoteUseCase(getIt<NoteItemRepository>()));
  getIt.registerLazySingleton(() => UpdateNoteUseCase(getIt<NoteItemRepository>()));
  getIt.registerLazySingleton(() => DeleteNoteUseCase(getIt<NoteItemRepository>()));

  // ── Notes – Plan Use Cases ────────────────────────────────────────────────
  getIt.registerLazySingleton(() => GetAllPlansUseCase(getIt<NotePlanRepository>()));
  getIt.registerLazySingleton(() => GetPlanByIdUseCase(getIt<NotePlanRepository>()));
  getIt.registerLazySingleton(() => CreatePlanUseCase(getIt<NotePlanRepository>()));
  getIt.registerLazySingleton(() => UpdatePlanUseCase(getIt<NotePlanRepository>()));
  getIt.registerLazySingleton(() => DeletePlanUseCase(getIt<NotePlanRepository>()));
}

