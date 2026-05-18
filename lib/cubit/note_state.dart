import 'package:notes_app_t3lm/models/note_model.dart';

abstract class NoteState {}

class NoteInitial extends NoteState {}

class NoteLoading extends NoteState {}

class NoteLoaded extends NoteState {
  final List<Note> notes;
  final List<Note> filteredNotes;
  final String searchQuery;

  NoteLoaded({
    required this.notes,
    required this.filteredNotes,
    this.searchQuery = '',
  });

  NoteLoaded copyWith({
    List<Note>? notes,
    List<Note>? filteredNotes,
    String? searchQuery,
  }) {
    return NoteLoaded(
      notes: notes ?? this.notes,
      filteredNotes: filteredNotes ?? this.filteredNotes,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}
