import 'package:equatable/equatable.dart';
import '../../domain/entities/note_link.dart';

abstract class LinkState extends Equatable {
  const LinkState();
  @override
  List<Object?> get props => [];
}

class LinkInitial extends LinkState {
  const LinkInitial();
}

class LinkLoading extends LinkState {
  const LinkLoading();
}

class LinkLoaded extends LinkState {
  final List<NoteLink> links;
  const LinkLoaded(this.links);
  @override
  List<Object?> get props => [links];
}

class LinkError extends LinkState {
  final String message;
  const LinkError(this.message);
  @override
  List<Object?> get props => [message];
}

class LinkSaved extends LinkState {
  const LinkSaved();
}

class LinkDeleted extends LinkState {
  const LinkDeleted();
}

