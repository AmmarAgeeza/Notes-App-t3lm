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

  Map<String, Object> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'category_id': category.id,
      'created_at': createdAt.millisecondsSinceEpoch,
      'is_favorite': isFavorite ? 1 : 0,
    };
  }
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      category: NoteCategory.presetCategories.firstWhere(
        (category) => category.id == map['category_id'],
        orElse: () => NoteCategory.personal,
      ),
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
      isFavorite: (map['is_favorite'] as int) == 1,
    );
  }
}
