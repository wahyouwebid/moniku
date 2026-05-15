import '../../../../core/foundation/base/use_case.dart';
import '../entities/note_item.dart';
import '../repositories/note_item_repository.dart';

class GetAllNotesUseCase extends UseCaseNoParams<List<NoteItem>> {
  final NoteItemRepository repository;
  GetAllNotesUseCase(this.repository);

  @override
  Future<List<NoteItem>> call() => repository.getAll();
}

class GetNoteByIdUseCase extends UseCase<NoteItem?, int> {
  final NoteItemRepository repository;
  GetNoteByIdUseCase(this.repository);

  @override
  Future<NoteItem?> call(int id) => repository.getById(id);
}

class CreateNoteUseCase extends UseCase<NoteItem, NoteItem> {
  final NoteItemRepository repository;
  CreateNoteUseCase(this.repository);

  @override
  Future<NoteItem> call(NoteItem note) => repository.create(note);
}

class UpdateNoteUseCase extends UseCase<NoteItem, NoteItem> {
  final NoteItemRepository repository;
  UpdateNoteUseCase(this.repository);

  @override
  Future<NoteItem> call(NoteItem note) => repository.update(note);
}

class DeleteNoteUseCase extends UseCase<void, int> {
  final NoteItemRepository repository;
  DeleteNoteUseCase(this.repository);

  @override
  Future<void> call(int id) => repository.delete(id);
}

