import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/doa_model.dart';

class DoaRepository {
  Future<List<DoaModel>> fetchDaftarDoa() async {
    // Direct API call — no CORS proxy needed in Flutter mobile
    const String apiUrl = 'https://doa-doa-api-ahmadramadhan.fly.dev/api';
    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        return data.map((e) => DoaModel.fromJson(e)).toList();
      } else {
        throw Exception('Server Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Gagal memuat doa: $e');
    }
  }
}