import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_t3lm/models/note_model.dart';
import 'package:notes_app_t3lm/cubit/note_state.dart';
import 'package:notes_app_t3lm/data/database_helper.dart';

class NoteCubit extends Cubit<NoteState> {
  final DatabaseHelper _databaseHelper;

  NoteCubit(this._databaseHelper) : super(NoteInitial()) {
    loadNotes();
  }

  Future<void> loadNotes() async {
    emit(NoteLoading());
    try {
      final notes = await _databaseHelper.getAllNotes();
      emit(NoteLoaded(
        notes: notes,
        filteredNotes: notes,
        searchQuery: '',
      ));
    } catch (e) {
      emit(NoteLoaded(notes: [], filteredNotes: []));
    }
  }

  void searchNotes(String query) {
    final currentState = state;
    if (currentState is! NoteLoaded) return;

    if (query.isEmpty) {
      emit(currentState.copyWith(
        filteredNotes: currentState.notes,
        searchQuery: '',
      ));
    } else {
      final filtered = currentState.notes.where((note) {
        return note.title.toLowerCase().contains(query.toLowerCase()) ||
            note.content.toLowerCase().contains(query.toLowerCase());
      }).toList();

      emit(currentState.copyWith(
        filteredNotes: filtered,
        searchQuery: query,
      ));
    }
  }

  Future<void> addNote(Note note) async {
    await _databaseHelper.insertNote(note);
    await loadNotes();
  }

  Future<void> updateNote(Note updatedNote) async {
    await _databaseHelper.updateNote(updatedNote);
    await loadNotes();
  }

  Future<void> deleteNote(String id) async {
    await _databaseHelper.deleteNote(id);
    await loadNotes();
  }

  Future<void> toggleFavorite(String id) async {
    final currentState = state;
    if (currentState is! NoteLoaded) return;

    final note = currentState.notes.firstWhere((n) => n.id == id);
    final updatedNote = note.copyWith(isFavorite: !note.isFavorite);

    await _databaseHelper.updateNote(updatedNote);
    await loadNotes();
  }
}
