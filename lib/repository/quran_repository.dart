import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/quran_model.dart';

class QuranRepository {
  Future<List<SuratModel>> fetchDaftarSurat() async {
    final response = await http.get(Uri.parse('https://equran.id/api/v2/surat'));
    if (response.statusCode == 200) {
      List data = json.decode(response.body)['data'];
      return data.map((e) => SuratModel.fromJson(e)).toList();
    }
    throw Exception('Gagal memuat daftar surat');
  }

  Future<Map<String, dynamic>> fetchDetailSurat(int nomor) async {
    final response = await http.get(Uri.parse('https://equran.id/api/v2/surat/$nomor'));
    if (response.statusCode == 200) {
      return json.decode(response.body)['data'];
    }
    throw Exception('Gagal memuat isi surat');
  }
}