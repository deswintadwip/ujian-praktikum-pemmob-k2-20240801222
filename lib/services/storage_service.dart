import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/saving_entry.dart';

/// Penyimpanan lokal savings.json.
/// - Android/iOS: file savings.json di folder dokumen (path_provider)
/// - Web (Chrome): path_provider tidak tersedia, jadi isi JSON yang sama
///   disimpan di localStorage dengan key 'savings.json'
class StorageService {
  static const _fileName = 'savings.json';

  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  Future<String?> _read() async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_fileName);
    }
    final f = await _file();
    return await f.exists() ? f.readAsString() : null;
  }

  Future<List<SavingEntry>> load() async {
    final txt = await _read();
    if (txt == null || txt.trim().isEmpty) return [];
    final List data = jsonDecode(txt);
    return data.map((e) => SavingEntry.fromJson(e)).toList();
  }

  Future<void> save(List<SavingEntry> list) async {
    final txt = jsonEncode(list.map((e) => e.toJson()).toList());
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_fileName, txt);
      return;
    }
    final f = await _file();
    await f.writeAsString(txt);
  }
}
