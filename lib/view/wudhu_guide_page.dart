import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';

class WudhuGuidePage extends StatelessWidget {
  const WudhuGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = [
      {'title': 'Membaca Bismillah & Niat', 'desc': 'Niat wudhu di dalam hati dan membaca Bismillah.'},
      {'title': 'Mencuci Kedua Telapak Tangan', 'desc': 'Membasuh kedua telapak tangan 3 kali hingga sela-sela jari.'},
      {'title': 'Berkumur', 'desc': 'Memasukkan air ke mulut dan mengeluarkannya, dilakukan 3 kali.'},
      {'title': 'Membersihkan Hidung (Istinsyaq)', 'desc': 'Menghirup air ke hidung lalu mengeluarkannya, 3 kali.'},
      {'title': 'Membasuh Wajah', 'desc': 'Membasuh seluruh wajah secara merata sebanyak 3 kali.'},
      {'title': 'Membasuh Tangan hingga Siku', 'desc': 'Membasuh tangan kanan lalu kiri dari ujung jari hingga siku, 3 kali.'},
      {'title': 'Mengusap Kepala & Telinga', 'desc': 'Mengusap sebagian/seluruh kepala dilanjutkan ke telinga 1 kali.'},
      {'title': 'Membasuh Kaki hingga Mata Kaki', 'desc': 'Membasuh kaki kanan lalu kiri hingga mata kaki, 3 kali.'},
      {'title': 'Berdoa Setelah Wudhu', 'desc': 'Asyhadu allaa ilaaha illallaah wahdahu laa syariikalah...'},
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text("Tata Cara Wudhu", style: AppTypography.headingMedium),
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
