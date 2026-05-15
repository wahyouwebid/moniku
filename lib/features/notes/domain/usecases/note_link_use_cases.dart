import '../../../../core/foundation/base/use_case.dart';
import '../entities/note_link.dart';
import '../repositories/note_link_repository.dart';

class GetAllLinksUseCase extends UseCaseNoParams<List<NoteLink>> {
  final NoteLinkRepository repository;
  GetAllLinksUseCase(this.repository);

  @override
  Future<List<NoteLink>> call() => repository.getAll();
}

class GetLinkByIdUseCase extends UseCase<NoteLink?, int> {
  final NoteLinkRepository repository;
  GetLinkByIdUseCase(this.repository);

  @override
  Future<NoteLink?> call(int id) => repository.getById(id);
}

class CreateLinkUseCase extends UseCase<NoteLink, NoteLink> {
  final NoteLinkRepository repository;
  CreateLinkUseCase(this.repository);

  @override
  Future<NoteLink> call(NoteLink link) => repository.create(link);
}

class UpdateLinkUseCase extends UseCase<NoteLink, NoteLink> {
  final NoteLinkRepository repository;
  UpdateLinkUseCase(this.repository);

  @override
  Future<NoteLink> call(NoteLink link) => repository.update(link);
}

class DeleteLinkUseCase extends UseCase<void, int> {
  final NoteLinkRepository repository;
  DeleteLinkUseCase(this.repository);

  @override
  Future<void> call(int id) => repository.delete(id);
}

