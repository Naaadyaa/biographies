import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReadingProgressService {
  static const String _prefixWriter = 'w_';
  static const String _prefixArticle = 'a_';

  static Future<double> getProgressWriter(int id) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble('$_prefixWriter$id') ?? 0.0;
  }

  static Future<void> saveProgressWriter(int id, double progress) async {
    if (progress <= 0.0) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('$_prefixWriter$id', progress);
  }

  static Future<bool> isReadWriter(int id) async {
    final progress = await getProgressWriter(id);
    return progress >= 0.95; // 95% и выше = прочитано
  }

  static Future<void> markAsReadWriter(int id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('$_prefixWriter$id', 1.0);
  }
  static Future<double> getProgressArticle(int id) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble('$_prefixArticle$id') ?? 0.0;
  }

  static Future<void> saveProgressArticle(int id, double progress) async {
    if (progress <= 0.0) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('$_prefixArticle$id', progress);
  }

  static Future<bool> isReadArticle(int id) async {
    final progress = await getProgressArticle(id);
    return progress >= 0.95; // 95% и выше = прочитано
  }

  static Future<void> markAsReadArticle(int id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('$_prefixArticle$id', 1.0);
  }
}
