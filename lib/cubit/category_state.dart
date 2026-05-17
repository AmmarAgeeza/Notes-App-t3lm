import 'package:notes_app_t3lm/models/note_category.dart';

abstract class CategoryState {}

class CategoryInitial extends CategoryState {}

class CategoryLoaded extends CategoryState {
  final List<NoteCategory> categories;

  CategoryLoaded(this.categories);
}
