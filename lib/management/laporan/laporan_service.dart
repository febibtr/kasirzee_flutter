import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:kasir/model/laporan_model.dart';

class LaporanService {
  Future<List<Laporan>> fetchLaporan() async {
    final response = await http.get(Uri.parse('http://127.0.0.1:8000/api/laporan'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body); // Parsing JSON
      final List<dynamic> laporanJson = data['data']; // Ambil data dari key 'data'
      return laporanJson.map((json) => Laporan.fromJson(json)).toList(); // Convert ke List<Laporan>
    } else {
      throw Exception('Failed to load laporan');
    }
  }
}
