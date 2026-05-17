import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'package:notes_app_t3lm/cubit/note_cubit.dart';
import 'package:notes_app_t3lm/cubit/category_cubit.dart';
import 'package:notes_app_t3lm/cubit/category_state.dart';
import 'package:notes_app_t3lm/models/note_category.dart';
import 'package:notes_app_t3lm/models/note_model.dart';
import 'package:notes_app_t3lm/widgets/category_selector.dart';
import 'package:notes_app_t3lm/widgets/note_content_field.dart';
import 'package:notes_app_t3lm/widgets/note_app_bar.dart';
import 'package:notes_app_t3lm/core/constants/app_colors.dart';

class AddNoteView extends StatefulWidget {
  const AddNoteView({super.key});

  @override
  State<AddNoteView> createState() => _AddNoteViewState();
}

class _AddNoteViewState extends State<AddNoteView> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  NoteCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();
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

    final note = Note(
      id: const Uuid().v4(),
      title: _titleController.text.trim(),
      
      content: _contentController.text.trim(),
      category: _selectedCategory!,
      createdAt: DateTime.now(),
    );

    context.read<NoteCubit>().addNote(note);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CategoryCubit, CategoryState>(
      listener: (context, state) {
        if (state is CategoryLoaded &&
            state.categories.isNotEmpty &&
            _selectedCategory == null) {
          _selectedCategory = state.categories.first;
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.backgroundLight,
        appBar: NoteAppBar(
          title: 'New Note',
          onSave: _saveNote,
          saveButtonColor: const Color(0xFF4F46E5),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _buildTitleField(),
              const SizedBox(height: 8),
              CategorySelector(
                selectedCategory: _selectedCategory,
                onCategorySelected: (category) {
                  setState(() => _selectedCategory = category);
                },
              ),
              const SizedBox(height: 16),
              NoteContentField(
                controller: _contentController,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitleField() {
    return TextField(
      controller: _titleController,
      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: const Color(0xB2464555),
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
      decoration: const InputDecoration(
        hintText: 'Title',
        border: InputBorder.none,
        contentPadding: EdgeInsets.zero,
        isDense: true,
      ),
    );
  }
}
