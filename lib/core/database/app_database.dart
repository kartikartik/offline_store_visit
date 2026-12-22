import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../../domain/entities/visit.dart';

class AppDatabase {
  Database? _database;
  Future<Database> get database async => _database ??= await openDatabase(
    p.join(await getDatabasesPath(), 'field_visits.db'), version: 1,
    onCreate: (db, version) => db.execute('''CREATE TABLE visits(
      id TEXT PRIMARY KEY, shop_name TEXT NOT NULL, outcome TEXT NOT NULL,
      note TEXT, visit_date TEXT NOT NULL, sync_status TEXT NOT NULL,
      retry_count INTEGER NOT NULL DEFAULT 0, last_sync_attempt TEXT,
      created_at TEXT NOT NULL, updated_at TEXT NOT NULL, synced_at TEXT, last_error TEXT)'''),
  );
  Future<void> save(Visit visit) async => (await database).insert('visits', visit.toMap(), conflictAlgorithm: ConflictAlgorithm.abort);
  Future<List<Visit>> allVisits() async => (await (await database).query('visits', orderBy:'visit_date DESC')).map(Visit.fromMap).toList();
  Future<List<Visit>> pendingVisits() async => (await (await database).query('visits', where:'sync_status != ?', whereArgs:['synced'], orderBy:'created_at')).map(Visit.fromMap).toList();
  Future<void> updateSync(String id, {required String status, required int retries, String? error, String? syncedAt}) async => (await database).update('visits', {'sync_status':status, 'retry_count':retries, 'last_sync_attempt':DateTime.now().toUtc().toIso8601String(), 'updated_at':DateTime.now().toUtc().toIso8601String(), 'last_error':error, 'synced_at':syncedAt}, where:'id=?', whereArgs:[id]);
}
