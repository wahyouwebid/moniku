import 'package:equatable/equatable.dart';
import '../../domain/entities/note_item.dart';

abstract class NoteItemState extends Equatable {
  const NoteItemState();
  @override
  List<Object?> get props => [];
}

class NoteItemInitial extends NoteItemState {
  const NoteItemInitial();
}

class NoteItemLoading extends NoteItemState {
  const NoteItemLoading();
}

class NoteItemLoaded extends NoteItemState {
  final List<NoteItem> notes;
  const NoteItemLoaded(this.notes);
  @override
  List<Object?> get props => [notes];
}

class NoteItemError extends NoteItemState {
  final String message;
  const NoteItemError(this.message);
  @override
  List<Object?> get props => [message];
}

class NoteItemSaved extends NoteItemState {
  const NoteItemSaved();
}

class NoteItemDeleted extends NoteItemState {
  const NoteItemDeleted();
}

