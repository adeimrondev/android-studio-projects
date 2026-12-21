import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/profile_record.dart';

class DbService {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'praktikum9_profile.db');

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE profile (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT,
            phone TEXT,
            location TEXT,
            image_path TEXT,
            updated_at TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE profile_history (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT,
            phone TEXT,
            location TEXT,
            image_path TEXT,
            updated_at TEXT
          )
        ''');
      },
    );
    return _db!;
  }

  static Future<ProfileRecord?> getLatestProfile() async {
    final db = await database;
    final rows = await db.query('profile', orderBy: 'id DESC', limit: 1);
    if (rows.isEmpty) return null;
    return ProfileRecord.fromMap(rows.first);
  }

  static Future<void> saveProfileAndHistory(ProfileRecord record) async {
    final db = await database;
    await db.transaction((txn) async {
      final existing = await txn.query('profile', limit: 1);
      if (existing.isEmpty) {
        await txn.insert('profile', record.toMap());
      } else {
        final existingId = existing.first['id'] as int;
        await txn.update(
          'profile',
          record.toMap(),
          where: 'id = ?',
          whereArgs: [existingId],
        );
      }
      await txn.insert('profile_history', record.toMap());
    });
  }

  static Future<List<ProfileRecord>> getHistory() async {
    final db = await database;
    final rows = await db.query('profile_history', orderBy: 'id DESC');
    return rows.map(ProfileRecord.fromMap).toList();
  }

  static Future<void> clearAll() async {
    final db = await database;
    await db.delete('profile');
    await db.delete('profile_history');
  }
}