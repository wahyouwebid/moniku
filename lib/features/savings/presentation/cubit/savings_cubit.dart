import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/savings_goal.dart';
import '../../domain/usecases/get_all_savings_use_case.dart';
import '../../domain/usecases/get_savings_goal_by_id_use_case.dart';
import '../../domain/usecases/create_savings_goal_use_case.dart';
import '../../domain/usecases/update_savings_goal_use_case.dart';
import '../../domain/usecases/delete_savings_goal_use_case.dart';
import '../states/savings_state.dart';

class SavingsCubit extends Cubit<SavingsState> {
  final GetAllSavingsUseCase _getAllSavings;
  final GetSavingsGoalByIdUseCase _getById;
  final CreateSavingsGoalUseCase _createGoal;
  final UpdateSavingsGoalUseCase _updateGoal;
  final DeleteSavingsGoalUseCase _deleteGoal;

  SavingsCubit({
    required GetAllSavingsUseCase getAllSavings,
    required GetSavingsGoalByIdUseCase getById,
    required CreateSavingsGoalUseCase createGoal,
    required UpdateSavingsGoalUseCase updateGoal,
    required DeleteSavingsGoalUseCase deleteGoal,
  })  : _getAllSavings = getAllSavings,
        _getById = getById,
        _createGoal = createGoal,
        _updateGoal = updateGoal,
        _deleteGoal = deleteGoal,
        super(const SavingsInitial());

  Future<void> loadAll() async {
    emit(const SavingsLoading());
    try {
      final goals = await _getAllSavings();
      emit(SavingsLoaded(goals: goals));
    } catch (e) {
      emit(SavingsError(e.toString()));
    }
  }

  Future<void> loadById(int id) async {
    emit(const SavingsLoading());
    try {
      final goal = await _getById(id);
      if (goal != null) {
        emit(SavingsDetailLoaded(goal));
      } else {
        emit(const SavingsError('Savings goal not found'));
      }
    } catch (e) {
      emit(SavingsError(e.toString()));
    }
  }

  Future<void> addGoal(SavingsGoal goal) async {
    try {
      await _createGoal(goal);
      emit(const SavingsSaved());
    } catch (e) {
      emit(SavingsError(e.toString()));
    }
  }

  Future<void> updateGoal(SavingsGoal goal) async {
    try {
      await _updateGoal(goal);
      emit(const SavingsSaved());
    } catch (e) {
      emit(SavingsError(e.toString()));
    }
  }

  Future<void> deleteGoal(int id) async {
    try {
      await _deleteGoal(id);
      emit(const SavingsDeleted());
    } catch (e) {
      emit(SavingsError(e.toString()));
    }
  }
}
