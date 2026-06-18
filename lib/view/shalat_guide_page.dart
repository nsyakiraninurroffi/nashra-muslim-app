import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';

class ShalatGuidePage extends StatelessWidget {
  const ShalatGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = [
      {'title': 'Niat', 'desc': 'Niat dilakukan di dalam hati sesuai shalat yang dikerjakan.'},
      {'title': 'Takbiratul Ihram', 'desc': 'Mengangkat kedua tangan sejajar telinga sambil mengucapkan Allahu Akbar.'},
      {'title': 'Membaca Doa Iftitah', 'desc': 'Sunnah membaca doa Iftitah sebelum membaca surah Al-Fatihah.'},
      {'title': 'Membaca Surah Al-Fatihah', 'desc': 'Wajib membaca Al-Fatihah di setiap rakaat.'},
      {'title': 'Membaca Surah Pendek', 'desc': 'Sunnah membaca ayat atau surah pendek setelah Al-Fatihah pada rakaat pertama dan kedua.'},
      {'title': 'Ruku\'', 'desc': 'Membungkuk dengan punggung lurus sambil membaca tasbih ruku\'.'},
      {'title': 'I\'tidal', 'desc': 'Bangkit dari ruku\' sambil membaca doa I\'tidal.'},
      {'title': 'Sujud', 'desc': 'Sujud dengan 7 anggota badan menyentuh lantai, membaca tasbih sujud.'},
      {'title': 'Duduk di Antara Dua Sujud', 'desc': 'Duduk dengan membaca doa "Rabbighfirlii warhamnii...".'},
      {'title': 'Tasyahud Awal / Akhir', 'desc': 'Duduk membaca tahiyat dan shalawat.'},
      {'title': 'Salam', 'desc': 'Menoleh ke kanan lalu ke kiri mengucapkan salam.'},
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text("Tata Cara Shalat", style: AppTypography.headingMedium),
      ),
      body: Stack(
        children: [
          const AuroraBackground(),
          ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.lg),
            itemCount: steps.length,
            separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (context, index) {
              return GlassCard(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.emerald.withOpacity(0.2),
                    foregroundColor: AppColors.emerald,
                    child: Text('${index + 1}', style: AppTypography.labelLarge.copyWith(color: AppColors.emerald)),
                  ),
                  title: Text(steps[index]['title']!, style: AppTypography.headingSmall),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(steps[index]['desc']!, style: AppTypography.bodySmall),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
