import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';
import 'wudhu_guide_page.dart';
import 'shalat_guide_page.dart';

class PrayerDetailPage extends StatelessWidget {
  const PrayerDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text("Detail Waktu Shalat", style: AppTypography.headingMedium),
      ),
      body: Stack(
        children: [
          const AuroraBackground(),
          SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GlassCard(
                  gradient: AppColors.heroGradient,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    children: [
                      const Icon(Icons.mosque_rounded, color: Colors.white, size: 64),
                      const SizedBox(height: AppSpacing.md),
                      Text("Keutamaan Shalat Tepat Waktu", style: AppTypography.headingLarge.copyWith(color: Colors.white), textAlign: TextAlign.center),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        "Shalat adalah amalan pertama yang akan dihisab pada hari kiamat. Mari jaga shalat kita agar senantiasa tepat waktu.",
                        style: AppTypography.bodyMedium.copyWith(color: AppColors.emeraldSoft),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text("Panduan Shalat", style: AppTypography.headingMedium),
                const SizedBox(height: AppSpacing.md),
                GlassCard(
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.emerald.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: const Icon(Icons.water_drop_outlined, color: AppColors.emerald),
                    ),
                    title: Text("Tata Cara Wudhu", style: AppTypography.headingSmall),
                    subtitle: Text("Panduan wudhu sesuai sunnah", style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary)),
                    trailing: const Icon(Icons.chevron_right, color: AppColors.emerald),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const WudhuGuidePage()));
                    },
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                GlassCard(
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.emerald.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: const Icon(Icons.man_outlined, color: AppColors.emerald),
                    ),
                    title: Text("Tata Cara Shalat", style: AppTypography.headingSmall),
                    subtitle: Text("Rukun dan sunnah shalat", style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary)),
                    trailing: const Icon(Icons.chevron_right, color: AppColors.emerald),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ShalatGuidePage()));
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
