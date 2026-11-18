import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._internal();
  static final AppDatabase _instance = AppDatabase._internal();
  static AppDatabase get instance => _instance;

  static const String _dbName = 'ecommerce_app.db';
  static const int _dbVersion = 1;

  static const String tableAccountDrafts = 'account_drafts';

  Database? _db;

  //!  أرجع الاتصال الحالي أو أنشئه
  Future<Database> get database async => _db ??= await _init();

  Future<Database> _init() async {
    final path = join(await getDatabasesPath(), _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onConfigure: (db) async {
        // تفعيل المفاتيح الأجنبية (Foreign Keys)
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableAccountDrafts(
        id INTEGER PRIMARY KEY,
        name TEXT ,
        email TEXT ,
        commercial_name TEXT ,
        commercial_account TEXT ,
        store_license_path TEXT ,
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // ضع هنا شروط الترقية بالترتيب
  }

  /// إغلاق الاتصال
  Future<void> close() async {
    await _db?.close();
    _db = null;
  }
}
