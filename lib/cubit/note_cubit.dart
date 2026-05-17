import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_t3lm/models/note_category.dart';
import 'package:notes_app_t3lm/models/note_model.dart';
import 'package:notes_app_t3lm/cubit/note_state.dart';

class NoteCubit extends Cubit<NoteState> {
  NoteCubit() : super(NoteInitial()) {
    loadDummyNotes();
  }

  void loadDummyNotes() {
    final now = DateTime.now();
    final notes = [
      Note(
        id: '1',
        title: 'Project Apollo',
        content:
            'Finalize the research phase for the new design system deployment. The current focus is on mapping out the "Digital Paper" aesthetic across all key mobile screens.',
        category: NoteCategory.work,
        createdAt: now.subtract(const Duration(hours: 2)),
        isFavorite: false,
      ),
      Note(
        id: '2',
        title: 'Weekend Trip',
        content:
            'Look into hiking trails near the coastal ridge. Maybe visit that new cafe?',
        category: NoteCategory.ideas,
        createdAt: now.subtract(const Duration(days: 1)),
        isFavorite: false,
      ),
      Note(
        id: '3',
        title: 'Groceries',
        content:
            'Oat milk, avocados, whole grain bread, dark chocolate 85%...',
        category: NoteCategory.personal,
        createdAt: DateTime(now.year, now.month, 24),
        isFavorite: false,
      ),
      Note(
        id: '4',
        title: 'Client Feedback',
        content:
            'Review the latest feedback on the prototype. Need to adjust the indigo saturation.',
        category: NoteCategory.work,
        createdAt: DateTime(now.year, now.month, 22),
        isFavorite: false,
      ),
      Note(
        id: '5',
        title: 'App Features',

        content:
            'Voice-to-text integration and better tag management for heavy users.',
        category: NoteCategory.ideas,
        createdAt: DateTime(now.year, now.month, 20),
        isFavorite: false,
      ),
      Note(
        id: '6',
        title: 'Book List',
        content:
            'The Psychology of Money, Atomic Habits, and Digital Minimalism.',
        category: NoteCategory.personal,
        createdAt: DateTime(now.year, now.month, 18),
        isFavorite: false,
      ),
    ];

    emit(NoteLoaded(
      notes: notes,
      filteredNotes: notes,
      searchQuery: '',
    ));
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

  void addNote(Note note) {
    final currentState = state;
    if (currentState is! NoteLoaded) return;
    final updatedNotes = [note, ...currentState.notes];
    emit(currentState.copyWith(
      notes: updatedNotes,
      filteredNotes: currentState.searchQuery.isEmpty
          ? updatedNotes
          : _filterNotes(updatedNotes, currentState.searchQuery),
    ));
  }

  void updateNote(Note updatedNote) {
    final currentState = state;
    if (currentState is! NoteLoaded) return;

    final updatedNotes = currentState.notes.map((note) {
      return note.id == updatedNote.id ? updatedNote : note;
    }).toList();

    emit(currentState.copyWith(
      notes: updatedNotes,
      filteredNotes: currentState.searchQuery.isEmpty
          ? updatedNotes
          : _filterNotes(updatedNotes, currentState.searchQuery),
    ));
  }

  void deleteNote(String id) {
    final currentState = state;
    if (currentState is! NoteLoaded) return;

    final updatedNotes = currentState.notes.where((note) => note.id != id).toList();

    emit(currentState.copyWith(
      notes: updatedNotes,
      filteredNotes: currentState.searchQuery.isEmpty
          ? updatedNotes
          : _filterNotes(updatedNotes, currentState.searchQuery),
    ));
  }

  void toggleFavorite(String id) {
    final currentState = state;
    if (currentState is! NoteLoaded) return;

    final updatedNotes = currentState.notes.map((note) {
      if (note.id == id) {
        return note.copyWith(isFavorite: !note.isFavorite);
      }
      return note;
    }).toList();

    emit(currentState.copyWith(
      notes: updatedNotes,
      filteredNotes: currentState.searchQuery.isEmpty
          ? updatedNotes
          : _filterNotes(updatedNotes, currentState.searchQuery),
    ));
  }

  List<Note> _filterNotes(List<Note> notes, String query) {
    return notes.where((note) {
      return note.title.toLowerCase().contains(query.toLowerCase()) ||
          note.content.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
}
