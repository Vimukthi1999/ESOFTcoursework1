import 'package:get/get.dart';
import 'package:health_mate/database/health_record_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHandlerController extends GetxController {
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<Database> initializeDB() async {
    String path = await getDatabasesPath();
    return openDatabase(
      join(path, 'healthDB.db'),
      onCreate: (database, version) async {
        await database.execute(
          "CREATE	TABLE	health_records(id	INTEGER	PRIMARY	KEY	AUTOINCREMENT, date	TEXT	NOT NULL,steps	INTEGER	NOT	NULL, calories	INTEGER	NOT	NULL,	water	INTEGER	NOT	NULL)",
        );
      },
      version: 1,
    );
  }

  Future<int> insertHealthRecord(List<HealthRecord> healthrecord) async {
    int result = 0;
    final Database db = await initializeDB();
    for (var records in healthrecord) {
      result = await db.insert('health_records', records.toMap());
    }
    return result;
  }

  Future<List<HealthRecord>> readHealthRecords() async {
    final Database db = await initializeDB();
    final List<Map<String, Object?>> queryResult = await db.query(
      'health_records',
    );
    return queryResult.map((e) => HealthRecord.fromMap(e)).toList();
  }

  Future<void> updateHealthRecord(HealthRecord record) async {
    final db = await initializeDB();
    await db.update(
      'health_records',
      record.toMap(),
      where: "id	=	?",
      whereArgs: [record.id],
    );
  }

  Future<void> deleteHealthRecord(int id) async {
    final db = await initializeDB();
    await db.delete('health_records', where: "id	=	?", whereArgs: [id]);
  }

  Future<List<HealthRecord>> getRecordsByDate(String date) async {
    final db = await initializeDB();
    final result = await db.query(
      'health_records',
      where: 'date = ?',
      whereArgs: [date],
    );

    return result.map((e) => HealthRecord.fromMap(e)).toList();
  }
}
