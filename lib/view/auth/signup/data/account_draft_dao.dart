import 'package:sqflite/sqflite.dart';

import '../../../../../core/services/app_database.dart';
import '../../../../../models/user_model.dart';

class AccountDraftDao {
  Future<Database> get _db => AppDatabase.instance.database;

  static const int _draftId = 1;

  /// حفظ المسودة (إنشاء أو استبدال السجل الوحيد)
  Future<int> saveDraft(UserModel user) async => (await _db).insert(
    AppDatabase.tableAccountDrafts,
    {...user.toMap(), 'id': _draftId},
    conflictAlgorithm: ConflictAlgorithm.replace,
  );

  /// جلب المسودة
  Future<UserModel?> getDraft() async {
    final rows = await (await _db).query(
      AppDatabase.tableAccountDrafts,
      where: 'id = ?',
      whereArgs: [_draftId],
      limit: 1,
    );
    return rows.isEmpty ? null : UserModel.fromMap(rows.first);
  }

  /// حذف المسودة (يُستدعى بعد المزامنة الناجحة)
  Future<int> deleteDraft() async => (await _db).delete(
    AppDatabase.tableAccountDrafts,
    where: 'id = ?',
    whereArgs: [_draftId],
  );
}
