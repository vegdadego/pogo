import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class RecordsManager {
  static const String _recordsKey = 'breakout_records';
  static const int _maxRecords = 5; // Mantener solo los 5 mejores récords

  // Obtener récords guardados
  static Future<List<int>> getRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final recordsJson = prefs.getString(_recordsKey);

    if (recordsJson != null) {
      try {
        final List<dynamic> recordsList = jsonDecode(recordsJson);
        return recordsList.cast<int>();
      } catch (e) {
        return [];
      }
    }
    return [];
  }

  // Guardar nuevo récord
  static Future<void> saveRecord(int score) async {
    final prefs = await SharedPreferences.getInstance();
    List<int> records = await getRecords();

    // Agregar nuevo récord
    records.add(score);

    // Ordenar de mayor a menor
    records.sort((a, b) => b.compareTo(a));

    // Mantener solo los mejores récords
    if (records.length > _maxRecords) {
      records = records.take(_maxRecords).toList();
    }

    // Guardar en SharedPreferences
    final recordsJson = jsonEncode(records);
    await prefs.setString(_recordsKey, recordsJson);
  }

  // Verificar si un score es un nuevo récord
  static Future<bool> isNewRecord(int score) async {
    final records = await getRecords();
    if (records.length < _maxRecords) {
      return true; // Si no hay suficientes récords, cualquier score es récord
    }
    return score > records.last;
  }

  // Obtener posición del récord (1 = mejor, 2 = segundo mejor, etc.)
  static Future<int> getRecordPosition(int score) async {
    final records = await getRecords();
    return records.indexOf(score) + 1;
  }
}
