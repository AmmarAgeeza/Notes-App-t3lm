import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_t3lm/cubit/note_cubit.dart';
import 'package:notes_app_t3lm/models/note_category.dart';
import 'package:notes_app_t3lm/models/note_model.dart';
import 'package:notes_app_t3lm/widgets/category_selector.dart';
import 'package:notes_app_t3lm/widgets/note_content_field.dart';
import 'package:notes_app_t3lm/widgets/note_app_bar.dart';
import 'package:notes_app_t3lm/core/constants/app_colors.dart';

class EditNoteView extends StatefulWidget {
  final Note note;

  const EditNoteView({
    super.key,
    required this.note,
  });

  @override
  State<EditNoteView> createState() => _EditNoteViewState();
}

class _EditNoteViewState extends State<EditNoteView> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  NoteCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note.title);
    _contentController = TextEditingController(text: widget.note.content);
    _selectedCategory = widget.note.category;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _saveNote() {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a title')),
      );
      return;
    }

    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category')),
      );
      return;
    }

    final updatedNote = widget.note.copyWith(
      title: _titleController.text.trim(),
      description: _contentController.text.trim().isEmpty
          ? 'No description'
          : _contentController.text.trim().substring(
              0,
              _contentController.text.trim().length > 50
                  ? 50
                  : _contentController.text.trim().length,
            ),
      content: _contentController.text.trim(),
      category: _selectedCategory!,
    );

    context.read<NoteCubit>().updateNote(updatedNote);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: NoteAppBar(
        title: 'Edit Note',
        onSave: _saveNote,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            _buildTitleField(),
            const SizedBox(height: 8),
            CategorySelector(
              selectedCategory: _selectedCategory,
              onCategorySelected: (category) {
                setState(() => _selectedCategory = category);
              },
            ),
            const SizedBox(height: 16),
            _buildDivider(),
            NoteContentField(
              controller: _contentController,
              style: Theme.of(context).textTheme.bodyLarge,
              minHeight: 530,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleField() {
    return TextField(
      controller: _titleController,
      style: Theme.of(context).textTheme.displayLarge?.copyWith(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.64,
          ),
      decoration: const InputDecoration(
        border: InputBorder.none,
        contentPadding: EdgeInsets.zero,
        isDense: true,
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      color: AppColors.divider,
      margin: const EdgeInsets.only(top: 8, bottom: 16),
    );
  }
}
