import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/note_link.dart';
import '../../domain/usecases/note_link_use_cases.dart';
import '../states/link_state.dart';

class LinkCubit extends Cubit<LinkState> {
  final GetAllLinksUseCase _getAll;
  final GetLinkByIdUseCase _getById;
  final CreateLinkUseCase _create;
  final UpdateLinkUseCase _update;
  final DeleteLinkUseCase _delete;

  LinkCubit({
    required GetAllLinksUseCase getAll,
    required GetLinkByIdUseCase getById,
    required CreateLinkUseCase create,
    required UpdateLinkUseCase update,
    required DeleteLinkUseCase delete,
  })  : _getAll = getAll,
        _getById = getById,
        _create = create,
        _update = update,
        _delete = delete,
        super(const LinkInitial());

  Future<void> loadAll() async {
    emit(const LinkLoading());
    try {
      final links = await _getAll();
      emit(LinkLoaded(links));
    } catch (e) {
      emit(LinkError(e.toString()));
    }
  }

  Future<void> addLink(NoteLink link) async {
    try {
      await _create(link);
      emit(const LinkSaved());
    } catch (e) {
      emit(LinkError(e.toString()));
    }
  }

  Future<void> updateLink(NoteLink link) async {
    try {
      await _update(link);
      emit(const LinkSaved());
    } catch (e) {
      emit(LinkError(e.toString()));
    }
  }

  Future<void> deleteLink(int id) async {
    try {
      await _delete(id);
      emit(const LinkDeleted());
    } catch (e) {
      emit(LinkError(e.toString()));
    }
  }

  Future<NoteLink?> getById(int id) => _getById(id);
}

