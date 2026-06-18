import 'package:google_generative_ai/google_generative_ai.dart';
import 'dart:math';

class GeminiService {
  final GenerativeModel model;
  
  GeminiService(String apiKey)
      : model = GenerativeModel(
          model: 'gemini-1.5-flash',
          apiKey: apiKey,
        );

  Future<String> getResponse(String prompt) async {
    // Simulasi delay jaringan (1.5 detik)
    await Future.delayed(const Duration(milliseconds: 1500));

    final p = prompt.toLowerCase();
    
    // Keyword matching untuk simulasi AI Islami offline (Fallback)
    if (p.contains('assalamualaikum') || p.contains('salam')) {
      return "Wa'alaikumussalam warahmatullah wabarakatuh. Bismillah, ada yang bisa saya bantu hari ini?";
    } 
    else if (p.contains('siapa kamu') || p.contains('namamu')) {
      return "Bismillah, saya adalah Nashra AI, asisten virtual Islami Anda. Saya dirancang untuk membantu Anda menjawab pertanyaan seputar Islam, shalat, Al-Qur'an, dan gaya hidup Muslim. Ada yang ingin ditanyakan?";
    }
    else if (p.contains('doa') || p.contains('berdoa')) {
      return "Berdoa adalah inti ibadah. Salah satu doa yang baik dibaca setiap saat adalah:\n\n*Rabbana atina fid-dunya hasanah wa fil 'akhirati hasanah wa qina 'adhaban-nar*\n\nArtinya: 'Ya Tuhan kami, berilah kami kebaikan di dunia dan kebaikan di akhirat dan peliharalah kami dari siksa neraka.' (QS. Al-Baqarah: 201)";
    }
    else if (p.contains('shalat') || p.contains('sholat')) {
      return "Shalat adalah tiang agama. Menjaga shalat lima waktu tepat pada waktunya adalah amalan yang paling dicintai Allah. Pastikan Anda melihat jadwal shalat di aplikasi ini agar tidak terlewat, ya.";
    }
    else if (p.contains('puasa') || p.contains('ramadhan')) {
      return "Puasa Ramadhan adalah bulan penuh berkah dimana pintu surga dibuka. Perbanyaklah membaca Al-Qur'an, sedekah, dan menjaga lisan selama bulan suci ini.";
    }
    else if (p.contains('terima kasih') || p.contains('makasih')) {
      return "Sama-sama. Alhamdulillah. Semoga Allah senantiasa memberikan kemudahan dalam segala urusan Anda. Jangan ragu bertanya lagi jika ada hal lain yang ingin didiskusikan.";
    }
    
    // Default response dengan berbagai variasi
    final defaultResponses = [
      "Bismillah. Pertanyaan yang sangat bagus. Sebagai Muslim, kita diajarkan untuk selalu mencari ilmu. Namun, untuk saat ini saya sedang berfokus menjawab hal-hal dasar seputar ibadah sehari-hari. Silakan tanyakan seputar doa, shalat, atau puasa.",
      "Masya Allah, terima kasih atas pertanyaannya. Jawaban untuk hal tersebut membutuhkan rujukan dari Al-Qur'an dan Sunnah yang lebih mendalam. Untuk pertanyaan seputar panduan praktis ibadah, insya Allah saya siap membantu.",
      "Alhamdulillah, semangat belajarnya luar biasa. Mari kita mulai dengan mempelajari rukun iman dan rukun Islam, atau Anda bisa langsung membaca Al-Qur'an beserta terjemahannya di menu yang tersedia di aplikasi ini.",
      "Subhanallah. Itu adalah topik yang menarik. Namun saat ini saya belum bisa memberikan jawaban yang komprehensif terkait hal tersebut. Ada pertanyaan lain seputar amalan harian yang bisa saya bantu?",
    ];

    final rand = Random();
    return defaultResponses[rand.nextInt(defaultResponses.length)];
  }
}