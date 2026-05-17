import 'package:flutter/material.dart';
import 'package:notes_app_t3lm/core/constants/app_colors.dart';

class NoteCategory {
  final String id;
  final String name;
  final Color backgroundColor;
  final Color textColor;

  const NoteCategory({
    required this.id,
    required this.name,
    required this.backgroundColor,
    required this.textColor,
  });

  // Default preset categories
  static const work = NoteCategory(
    id: 'work',
    name: 'Work',
    backgroundColor: AppColors.categoryWorkBackground,
    textColor: AppColors.categoryWorkText,
  );

  static const ideas = NoteCategory(
    id: 'ideas',
    name: 'Ideas',
    backgroundColor: AppColors.categoryIdeasBackground,
    textColor: AppColors.categoryIdeasText,
  );

  static const personal = NoteCategory(
    id: 'personal',
    name: 'Personal',
    backgroundColor: AppColors.categoryPersonalBackground,
    textColor: AppColors.categoryPersonalText,
  );

  static const presetCategories = [
    work,
    ideas,
    personal,
  ];

  NoteCategory copyWith({
    String? id,
    String? name,
    Color? backgroundColor,
    Color? textColor,
  }) {
    return NoteCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NoteCategory && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
