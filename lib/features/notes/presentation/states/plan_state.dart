import 'package:equatable/equatable.dart';
import '../../domain/entities/note_plan.dart';

abstract class PlanState extends Equatable {
  const PlanState();
  @override
  List<Object?> get props => [];
}

class PlanInitial extends PlanState {
  const PlanInitial();
}

class PlanLoading extends PlanState {
  const PlanLoading();
}

class PlanLoaded extends PlanState {
  final List<NotePlan> plans;
  const PlanLoaded(this.plans);
  @override
  List<Object?> get props => [plans];
}

class PlanError extends PlanState {
  final String message;
  const PlanError(this.message);
  @override
  List<Object?> get props => [message];
}

class PlanSaved extends PlanState {
  const PlanSaved();
}

class PlanDeleted extends PlanState {
  const PlanDeleted();
}

