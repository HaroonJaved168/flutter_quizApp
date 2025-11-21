import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/question.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('quiz.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE questions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT NOT NULL,
        question TEXT NOT NULL,
        options TEXT,
        answer TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertQuestion(Question q) async {
    final db = await instance.database;
    return await db.insert('questions', q.toMap());
  }

  Future<List<Question>> getQuestions() async {
    final db = await instance.database;
    final result = await db.query('questions');
    return result.map((e) => Question.fromMap(e)).toList();
  }

  Future<int> deleteQuestion(int id) async {
    final db = await instance.database;
    return await db.delete('questions', where: 'id = ?', whereArgs: [id]);
  }
}
