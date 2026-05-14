import 'package:equatable/equatable.dart';
import '../../domain/entities/savings_goal.dart';

abstract class SavingsState extends Equatable {
  const SavingsState();

  @override
  List<Object?> get props => [];
}

class SavingsInitial extends SavingsState {
  const SavingsInitial();
}

class SavingsLoading extends SavingsState {
  const SavingsLoading();
}

class SavingsLoaded extends SavingsState {
  final List<SavingsGoal> goals;

  const SavingsLoaded({required this.goals});

  double get totalSavings => goals.fold(0, (sum, g) => sum + g.currentAmount);
  double get totalTarget => goals.fold(0, (sum, g) => sum + g.targetAmount);

  @override
  List<Object?> get props => [goals];
}

class SavingsError extends SavingsState {
  final String message;

  const SavingsError(this.message);

  @override
  List<Object?> get props => [message];
}

class SavingsSaved extends SavingsState {
  const SavingsSaved();
}

class SavingsDetailLoaded extends SavingsState {
  final SavingsGoal goal;

  const SavingsDetailLoaded(this.goal);

  @override
  List<Object?> get props => [goal];
}

class SavingsDeleted extends SavingsState {
  const SavingsDeleted();
}

