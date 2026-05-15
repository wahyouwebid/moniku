import 'package:equatable/equatable.dart';

class NoteLink extends Equatable {
  final int id;
  final String title;
  final String url;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;

  const NoteLink({
    required this.id,
    required this.title,
    required this.url,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  NoteLink copyWith({
    int? id,
    String? title,
    String? url,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return NoteLink(
      id: id ?? this.id,
      title: title ?? this.title,
      url: url ?? this.url,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, title, url, description, createdAt, updatedAt];
}

