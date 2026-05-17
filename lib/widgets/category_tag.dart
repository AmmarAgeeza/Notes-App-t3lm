import 'package:flutter/material.dart';
import 'package:notes_app_t3lm/models/note_category.dart';

class CategoryTag extends StatelessWidget {
  final NoteCategory category;
  final bool isSelected;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const CategoryTag({
    super.key,
    required this.category,
    this.isSelected = false,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 7),
        decoration: BoxDecoration(
          color: category.backgroundColor,
          borderRadius: BorderRadius.circular(9999),
          border: isSelected
              ? Border.all(color: const Color(0x334F46E5), width: 2)
              : null,
        ),
        child: Text(
          category.name,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: category.textColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
