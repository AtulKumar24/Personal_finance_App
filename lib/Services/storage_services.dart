import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService extends GetxService {
  late SharedPreferences _prefs;

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  // Save data
  Future<void> saveString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  Future<void> saveDouble(String key, double value) async {
    await _prefs.setDouble(key, value);
  }

  Future<void> saveList(String key, List<Map<String, dynamic>> list) async {
    String jsonString = jsonEncode(list);
    await _prefs.setString(key, jsonString);
  }

  // Get data
  String? getString(String key) {
    return _prefs.getString(key);
  }

  double getDouble(String key) {
    return _prefs.getDouble(key) ?? 0.0;
  }

  List<Map<String, dynamic>> getList(String key) {
    String? jsonString = _prefs.getString(key);
    if (jsonString != null) {
      try {
        List<dynamic> jsonList = jsonDecode(jsonString);
        return jsonList.cast<Map<String, dynamic>>();
      } catch (e) {
        return [];
      }
    }
    return [];
  }

  // Clear data
  Future<void> clear() async {
    await _prefs.clear();
  }
}