import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_t3lm/cubit/category_cubit.dart';
import 'package:notes_app_t3lm/cubit/category_state.dart';
import 'package:notes_app_t3lm/models/note_category.dart';
import 'package:notes_app_t3lm/widgets/category_tag.dart';
import 'package:notes_app_t3lm/widgets/add_category_dialog.dart';
import 'package:notes_app_t3lm/core/constants/app_colors.dart';

class CategorySelector extends StatelessWidget {
  final NoteCategory? selectedCategory;
  final ValueChanged<NoteCategory> onCategorySelected;

  const CategorySelector({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  void _showAddCategoryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const AddCategoryDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        if (state is! CategoryLoaded) {
          return const SizedBox();
        }
        final categories = state.categories;
        return Wrap(
          spacing: 8,
          children: [
            ...categories.map((category) {
              return CategoryTag(
                category: category,
                isSelected: selectedCategory?.id == category.id,
                onTap: () => onCategorySelected(category),
              );
            }),
            GestureDetector(
              onTap: () => _showAddCategoryDialog(context),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.addButtonBorder),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, size: 10.5),
              ),
            ),
          ],
        );
      },
    );
  }
}
