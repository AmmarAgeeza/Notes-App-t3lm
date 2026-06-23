import 'dart:async';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/note_model.dart';

class SqfliteHelper {
  // Singleton pattern
  static final SqfliteHelper instance = SqfliteHelper._();
  SqfliteHelper._() {
    openDB();
  }

  // table name
  final String notesTable = 'notes';

  // columns name
  final String idCol = 'id';
  final String titleCol = 'title';
  final String contentCol = 'content';
  final String categoryIdCol = 'categoryId';
  final String createdAtCol = 'createdAt';
  final String isFavoriteCol = 'isFavorite';

  Database? _database;
  Future<Database> get db async {
    if (_database != null) return _database!;
    _database = await openDB();
    return _database!;
  }

  // open database
  Future<Database> openDB() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'notes.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  // create database
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $notesTable (
        $idCol TEXT PRIMARY KEY,
        $titleCol TEXT,
        $contentCol TEXT,
        $categoryIdCol TEXT,
        $createdAtCol TEXT,
        $isFavoriteCol INTEGER
      )
    ''');
    print("table created successfully");
  }

  // CRUD
  // insert
  Future<void> insert(Note note) async {
    var database = await db;
    await database.insert(notesTable, note.toJson());
  }

  // select - read - get
  Future<List<Note>> getAllNotes() async {
    var database = await db;
    List<Map<String, dynamic>> notesMap = await database.query(notesTable);
    return notesMap.map((noteMap) => Note.fromJson(noteMap)).toList();
  }

  // update

  Future<void> update(Note note) async {
    var database = await db;
    await database.update(
      notesTable,
      note.toJson(),
      where: '$idCol = ?',
      whereArgs: [note.id],
    );
  }

  // delete
    Future<void> delete(String id) async {
    var database = await db;
    await database.delete(
      notesTable,
      where: '$idCol = ?',
      whereArgs: [id],
    );
  }
}
