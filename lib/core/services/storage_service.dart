import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService extends GetxService {
  late final SharedPreferences _prefs;

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  T? read<T>(String key) => _prefs.get(key) as T?;

  Map<String, dynamic>? readJson(String key) {
    final raw = _prefs.getString(key);
    return raw == null ? null : jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<bool> write(String key, Object value) => switch (value) {
    String v => _prefs.setString(key, v),
    int v => _prefs.setInt(key, v),
    double v => _prefs.setDouble(key, v),
    bool v => _prefs.setBool(key, v),
    List<String> v => _prefs.setStringList(key, v),
    _ => _prefs.setString(key, jsonEncode(value)),
  };

  Future<bool> remove(String key) => _prefs.remove(key);

  Future<bool> clear() => _prefs.clear();
}
