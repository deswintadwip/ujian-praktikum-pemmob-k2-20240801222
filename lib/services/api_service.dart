import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/saving_entry.dart';

class ApiService {
  static const _base = 'https://jsonplaceholder.typicode.com/posts';

  static const _sampleGoals = [
    'Trip ke Merbabu',
    'Jalan-jalan ke Cikini',
    'Beli Laptop Baru',
    'Biaya Sertifikasi',
    'Dana Darurat',
  ];

  Future<List<SavingEntry>> fetchEntries() async {
    final res = await http.get(Uri.parse('$_base?_limit=5'));
    if (res.statusCode != 200) throw Exception('GET gagal: ${res.statusCode}');
    final List data = jsonDecode(res.body);
    // Title dari API berbahasa latin (lorem ipsum), jadi diganti dengan
    // contoh target tabungan sehari-hari berdasarkan id.
    return data.map((e) {
      final json = Map<String, dynamic>.from(e);
      final id = (json['id'] as num).toInt();
      json['title'] = _sampleGoals[(id - 1) % _sampleGoals.length];
      return SavingEntry.fromJson(json);
    }).toList();
  }

  /// POST: NIM Genap -> NIM dicantumkan pada kolom catatan (body)
  Future<int> createEntry(SavingEntry e) async {
    final res = await http.post(
      Uri.parse(_base),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({
        'title': e.goalTitle,
        'body': e.notes,
        'depositAmount': e.depositAmount,
        'latitude': e.latitude,
        'longitude': e.longitude,
        'userId': 1,
      }),
    );
    if (res.statusCode != 201) throw Exception('POST gagal: ${res.statusCode}');
    return (jsonDecode(res.body)['id'] as num).toInt();
  }

  Future<void> deleteEntry(int id) async {
    final res = await http.delete(Uri.parse('$_base/$id'));
    if (res.statusCode != 200) throw Exception('DELETE gagal: ${res.statusCode}');
  }
}
