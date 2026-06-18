import 'package:flutter/material.dart';
import '../model/quran_model.dart';
import '../repository/quran_repository.dart';

class QuranViewModel extends ChangeNotifier {
  final QuranRepository repository;
  QuranViewModel(this.repository);

  List<SuratModel> listSurat = [];
  bool isLoading = false;
  String? error;

  Future<void> fetchSurat() async {
    if (listSurat.isNotEmpty) return; // Cache
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      listSurat = await repository.fetchDaftarSurat();
    } catch (e) {
      error = e.toString();
      debugPrint('QuranViewModel error: $e');
    }
    isLoading = false;
    notifyListeners();
  }

  String ayatArab = '';
  String ayatLatin = '';
  String ayatIndo = '';

  Future<void> ambilAyatHariIni() async {
    final List<Map<String, String>> dailyVerses = [
      {
        'arab': 'وَإِذَا سَأَلَكَ عِبَادِي عَنِّي فَإِنِّي قَرِيبٌ ۖ',
        'latin': 'Wa idzā sa\'alaka \'ibādī \'annī fa innī qarīb',
        'indo': 'Dan apabila hamba-hamba-Ku bertanya kepadamu tentang Aku, maka (jawablah), bahwasanya Aku adalah dekat. (QS. Al-Baqarah: 186)'
      },
      {
        'arab': 'فَاذْكُرُونِي أَذْكُرْكُمْ وَاشْكُرُوا لِي وَلَا تَكْفُرُونِ',
        'latin': 'Fażkurūnī ażkurkum wasykurū lī wa lā takfurūn',
        'indo': 'Karena itu, ingatlah kamu kepada-Ku niscaya Aku ingat (pula) kepadamu, dan bersyukurlah kepada-Ku, dan janganlah kamu mengingkari (nikmat)-Ku. (QS. Al-Baqarah: 152)'
      },
      {
        'arab': 'إِنَّ مَعَ الْعُسْرِ يُسْرًا',
        'latin': 'Inna ma\'al-\'usri yusrā',
        'indo': 'Sesungguhnya sesudah kesulitan itu ada kemudahan. (QS. Al-Insyirah: 6)'
      },
      {
        'arab': 'لَا يُكَلِّفُ اللَّهُ نَفْسًا إِلَّا وُسْعَهَا',
        'latin': 'Lā yukallifullāhu nafsan illā wus\'ahā',
        'indo': 'Allah tidak membebani seseorang melainkan sesuai dengan kesanggupannya. (QS. Al-Baqarah: 286)'
      },
    ];

    dailyVerses.shuffle();
    final selectedVerse = dailyVerses.first;

    ayatArab = selectedVerse['arab']!;
    ayatLatin = selectedVerse['latin']!;
    ayatIndo = selectedVerse['indo']!;
    notifyListeners();
  }

  Future<void> refresh() async {
    listSurat = [];
    await fetchSurat();
  }
}