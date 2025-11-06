
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:typing_practice/db_practice/practice_entity.dart';


class DBPractice extends GetxService {
  late Database dbBase;

  Future<DBPractice> init() async {
    await createPracticeDB();
    return this;
  }

  createPracticeDB() async {
    var dbPath = await getDatabasesPath();
    String path = join(dbPath, 'practice.db');

    dbBase = await openDatabase(path, version: 1,
        onCreate: (Database db, int version) async {
          await createPracticeTable(db);
        });
  }

  createPracticeTable(Database db) async {
    await db.execute(
        'CREATE TABLE IF NOT EXISTS practice (id INTEGER PRIMARY KEY, createdTime TEXT, type INTEGER, usedSecond INTEGER, speed TEXT, progress TEXT, accuracy TEXT)');
  }

  insertPractice(PracticeEntity entity) async {
    final id = await dbBase.insert('practice', {
      'createdTime': entity.createdTime.toIso8601String(),
      'type': entity.type,
      'usedSecond': entity.usedSecond,
      'speed': entity.speed,
      'progress': entity.progress,
      'accuracy': entity.accuracy,
    });
    return id;
  }

  cleanPracticeData() async {
    await dbBase.delete('practice');
  }

  Future<List<PracticeEntity>> getPracticeAllData() async {
    var result = await dbBase.query('practice', orderBy: 'createdTime DESC');
    return result.map((e) => PracticeEntity.fromJson(e)).toList();
  }
}
