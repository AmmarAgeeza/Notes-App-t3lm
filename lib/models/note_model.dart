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

  // to json
  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "content": content,
    "categoryId": category.id,
    "createdAt": createdAt.toIso8601String(),
    "isFavorite": isFavorite ? 1 : 0,
  };

  factory Note.fromJson(Map<String, dynamic> json) => Note(
    id: json["id"],
    title: json["title"],
    content: json["content"],
    category: NoteCategory.presetCategories.firstWhere(
      (category) => category.id == json["categoryId"],
      orElse: () => NoteCategory.personal,
    ),
    createdAt: DateTime.parse(json["createdAt"]),
    isFavorite: (json["isFavorite"]as int) == 1,
  );
}
