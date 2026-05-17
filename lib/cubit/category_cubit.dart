import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_t3lm/models/note_category.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryLoaded(NoteCategory.presetCategories));

  void addCategory(NoteCategory category) {
    final currentState = state;
    if (currentState is CategoryLoaded) {
      final updatedCategories = [...currentState.categories, category];
      emit(CategoryLoaded(updatedCategories));
    }
  }
}
