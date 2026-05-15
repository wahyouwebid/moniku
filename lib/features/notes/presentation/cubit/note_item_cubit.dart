import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/note_item.dart';
import '../../domain/usecases/note_item_use_cases.dart';
import '../states/note_item_state.dart';

class NoteItemCubit extends Cubit<NoteItemState> {
  final GetAllNotesUseCase _getAll;
  final GetNoteByIdUseCase _getById;
  final CreateNoteUseCase _create;
  final UpdateNoteUseCase _update;
  final DeleteNoteUseCase _delete;

  NoteItemCubit({
    required GetAllNotesUseCase getAll,
    required GetNoteByIdUseCase getById,
    required CreateNoteUseCase create,
    required UpdateNoteUseCase update,
    required DeleteNoteUseCase delete,
  })  : _getAll = getAll,
        _getById = getById,
        _create = create,
        _update = update,
        _delete = delete,
        super(const NoteItemInitial());

  Future<void> loadAll() async {
    emit(const NoteItemLoading());
    try {
      final notes = await _getAll();
      emit(NoteItemLoaded(notes));
    } catch (e) {
      emit(NoteItemError(e.toString()));
    }
  }

  Future<void> addNote(NoteItem note) async {
    try {
      await _create(note);
      emit(const NoteItemSaved());
    } catch (e) {
      emit(NoteItemError(e.toString()));
    }
  }

  Future<void> updateNote(NoteItem note) async {
    try {
      await _update(note);
      emit(const NoteItemSaved());
    } catch (e) {
      emit(NoteItemError(e.toString()));
    }
  }

  Future<void> deleteNote(int id) async {
    try {
      await _delete(id);
      emit(const NoteItemDeleted());
    } catch (e) {
      emit(NoteItemError(e.toString()));
    }
  }

  Future<NoteItem?> getById(int id) => _getById(id);
}

