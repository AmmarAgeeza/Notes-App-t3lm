import 'package:flutter/material.dart';
import 'package:notes_app_t3lm/app/app.dart';
import 'package:notes_app_t3lm/data/sqflite_helper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SqfliteHelper.instance.openDB();
  runApp(const NotesApp());
}
