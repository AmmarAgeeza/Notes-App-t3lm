import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_t3lm/cubit/note_cubit.dart';
import 'package:notes_app_t3lm/cubit/note_state.dart';
import 'package:notes_app_t3lm/models/note_model.dart';
import 'package:notes_app_t3lm/widgets/note_card.dart';
import 'package:notes_app_t3lm/widgets/search_bar.dart';
import 'package:notes_app_t3lm/widgets/app_header.dart';

class HomeView extends StatelessWidget {
  final VoidCallback onAddNote;

  const HomeView({
    super.key,
    required this.onAddNote,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    CustomSearchBar(
                      onChanged: (query) {
                        context.read<NoteCubit>().searchNotes(query);
                      },
                    ),
                    const SizedBox(height: 24),
                    BlocBuilder<NoteCubit, NoteState>(
                      builder: (context, state) {
                        if (state is NoteLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (state is NoteLoaded) {
                          return Column(
                            children: _buildNotes(context, state.filteredNotes),
                          );
                        }
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddNote,
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Widget> _buildNotes(BuildContext context, List<Note> notes) {
    if (notes.isEmpty) {
      return [
        const SizedBox(height: 100),
        Text(
          'No notes found',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF777587),
              ),
        ),
      ];
    }

    return notes.map((note) {
      return NoteCard(
        note: note,
        onTap: () => _navigateToEdit(context, note),
        onFavoriteToggle: () =>
            context.read<NoteCubit>().toggleFavorite(note.id),
        onDelete: () => _showDeleteDialog(context, note),
      );
    }).toList();
  }

  void _navigateToEdit(BuildContext context, Note note) {
    Navigator.pushNamed(context, '/edit', arguments: note);
  }

  void _showDeleteDialog(BuildContext context, Note note) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Note'),
        content: const Text('Are you sure you want to delete this note?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<NoteCubit>().deleteNote(note.id);
              Navigator.pop(dialogContext);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
