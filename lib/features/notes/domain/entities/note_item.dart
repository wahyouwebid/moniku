import 'package:equatable/equatable.dart';

class NoteItem extends Equatable {
  final int id;
  final String title;
  final String content;
  final String? imagePath;
  final int colorIndex;
  final DateTime createdAt;
  final DateTime updatedAt;

  const NoteItem({
    required this.id,
    required this.title,
    required this.content,
    this.imagePath,
    this.colorIndex = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  NoteItem copyWith({
    int? id,
    String? title,
    String? content,
    String? imagePath,
    int? colorIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return NoteItem(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      imagePath: imagePath ?? this.imagePath,
      colorIndex: colorIndex ?? this.colorIndex,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, title, content, imagePath, colorIndex, createdAt, updatedAt];
}

