
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class NXTRMemory {
  static const String _key = 'nxtr_conversations';

  Future<List<Map<String, dynamic>>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);

    if (data == null) return [];

    final decoded = jsonDecode(data);
    return List<Map<String, dynamic>>.from(decoded);
  }

  Future<void> save(List<Map<String, dynamic>> messages) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(messages));
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
