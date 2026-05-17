import 'package:flutter/material.dart';
import 'package:notes_app_t3lm/models/note_model.dart';
import 'package:notes_app_t3lm/views/add_note/add_note_view.dart';
import 'package:notes_app_t3lm/views/edit_note/edit_note_view.dart';
import 'package:notes_app_t3lm/views/home/home_view.dart';

class Routes {
  static const String home = '/';
  static const String add = '/add';
  static const String edit = '/edit';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (context) => HomeView(
            onAddNote: () {
              Navigator.pushNamed(context, Routes.add);
            },
          ),
        );
      case add:
        return MaterialPageRoute(
          builder: (context) => const AddNoteView(),
        );
      case edit:
        final note = settings.arguments as Note;
        return MaterialPageRoute(
          builder: (context) => EditNoteView(note: note),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}
