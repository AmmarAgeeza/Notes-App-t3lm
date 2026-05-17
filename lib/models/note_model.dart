import 'package:notes_app_t3lm/models/note_category.dart';

class Note {
  final String id;
  final String title;

  final String content;
  final NoteCategory category;
  final DateTime createdAt;
  final bool isFavorite;

  Note({
    required this.id,
    required this.title,
  
    required this.content,
    required this.category,
    required this.createdAt,
    this.isFavorite = false,
  });

  Note copyWith({
    String? id,
    String? title,
    String? description,
    String? content,
    NoteCategory? category,
    DateTime? createdAt,
    bool? isFavorite,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
