import 'dart:async';
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';

class RamadhanPage extends StatefulWidget {
  const RamadhanPage({super.key});

  @override
  State<RamadhanPage> createState() => _RamadhanPageState();
}

class _RamadhanPageState extends State<RamadhanPage> {
  Timer? _timer;
  Duration _timeLeft = Duration.zero;

  @override
  void initState() {
    super.initState();
    _calculateTimeLeft();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _calculateTimeLeft());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _calculateTimeLeft() {
    final now = DateTime.now();
    // Ramadhan 2026 estimated: March 17, 2026
    // Ramadhan 2027 estimated: March 6, 2027
    DateTime nextRamadhan;

    // Determine next upcoming Ramadhan dynamically
    // Based on Hijri calendar approximation (Ramadhan ~29.5 days, year ~354 days)
    // Using known dates: Ramadhan 1447H = Feb 28, 2026
    //                    Ramadhan 1448H = Feb 17, 2027
    const ramadhanDates = [
      (year: 2026, month: 2, day: 28), // 1 Ramadhan 1447 H
      (year: 2027, month: 2, day: 17), // 1 Ramadhan 1448 H
      (year: 2028, month: 2, day: 6),  // 1 Ramadhan 1449 H
    ];

    nextRamadhan = DateTime(ramadhanDates.last.year, ramadhanDates.last.month, ramadhanDates.last.day);
    for (final r in ramadhanDates) {
      final d = DateTime(r.year, r.month, r.day);
      if (d.isAfter(now)) {
        nextRamadhan = d;
        break;
      }
    }

    final diff = nextRamadhan.difference(now);
    if (mounted) {
      setState(() {
        _timeLeft = diff.isNegative ? Duration.zero : diff;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final days = _timeLeft.inDays;
    final hours = _timeLeft.inHours % 24;
    final minutes = _timeLeft.inMinutes % 60;
    final seconds = _timeLeft.inSeconds % 60;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Ramadhan", style: AppTypography.headingMedium),
            Text("Bulan Penuh Berkah", style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary)),
          ],
        ),
      ),
      body: Stack(
        children: [
          const AuroraBackground(),
          ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              // ── Realtime Countdown Card ──────────────────────────────────
              GlassCard(
                gradient: AppColors.heroGradient,
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.gold.withOpacity(0.15),
                        border: Border.all(color: AppColors.gold.withOpacity(0.3), width: 1.5),
                      ),
                      child: const Icon(Icons.nightlight_round, color: AppColors.gold, size: 40),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Menuju Ramadhan",
                      style: AppTypography.headingMedium.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Hitungan waktu realtime",
                      style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 20),
                    // Time blocks
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildTimeBlock(days.toString().padLeft(2, '0'), "Hari"),
                          _buildSeparator(),
                          _buildTimeBlock(hours.toString().padLeft(2, '0'), "Jam"),
                          _buildSeparator(),
                          _buildTimeBlock(minutes.toString().padLeft(2, '0'), "Menit"),
                          _buildSeparator(),
                          _buildTimeBlock(seconds.toString().padLeft(2, '0'), "Detik"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        "Ya Allah, sampaikanlah kami kepada bulan Ramadhan.",
                        style: AppTypography.bodySmall.copyWith(color: AppColors.emeraldSoft, fontStyle: FontStyle.italic),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // ── Doa Menyambut Ramadhan ────────────────────────────────
              Text("Doa Menyambut Ramadhan", style: AppTypography.headingSmall),
              const SizedBox(height: AppSpacing.sm),
              GlassCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "اللَّهُمَّ بَارِكْ لَنَا فِى رَجَبٍ وَشَعْبَانَ وَبَلِّغْنَا رَمَضَانَ",
                      style: AppTypography.arabicLarge.copyWith(color: AppColors.gold),
                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Allahumma baarik lanaa fii Rajab wa Sya'ban wa ballighnaa Ramadhan.",
                      style: AppTypography.bodySmall.copyWith(fontStyle: FontStyle.italic, color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Ya Allah, berkahilah kami di bulan Rajab dan Sya'ban, dan sampaikanlah kami pada bulan Ramadhan.",
                      style: AppTypography.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // ── Persiapan Ramadhan ────────────────────────────────────
              Text("Persiapan Menyambut Ramadhan", style: AppTypography.headingSmall),
              const SizedBox(height: AppSpacing.sm),
              _buildPreparationItem(
                icon: Icons.menu_book_rounded,
                title: "Perbanyak Membaca Al-Qur'an",
                desc: "Mulai biasakan tilawah setiap hari agar terbiasa saat Ramadhan tiba.",
              ),
              const SizedBox(height: 12),
              _buildPreparationItem(
                icon: Icons.wb_sunny_rounded,
                title: "Latihan Puasa Sunnah",
                desc: "Puasa Senin-Kamis atau puasa Ayyamul Bidh sebagai pemanasan fisik dan spiritual.",
              ),
              const SizedBox(height: 12),
              _buildPreparationItem(
                icon: Icons.water_drop_rounded,
                title: "Perbanyak Istighfar",
                desc: "Bersihkan hati dari dosa-dosa agar bisa memasuki Ramadhan dengan jiwa yang suci.",
              ),
              const SizedBox(height: 12),
              _buildPreparationItem(
                icon: Icons.favorite_rounded,
                title: "Perbanyak Sedekah",
                desc: "Latih diri untuk bersedekah agar terbiasa melipatgandakan amal di bulan Ramadhan.",
              ),
              const SizedBox(height: 100),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSeparator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, left: 4, right: 4),
      child: Text(
        ":",
        style: AppTypography.displayMedium.copyWith(color: AppColors.gold.withOpacity(0.6), fontSize: 24),
      ),
    );
  }

  Widget _buildTimeBlock(String value, String label) {
    return Column(
      children: [
        Container(
          width: 60,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.25),
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.gold.withOpacity(0.2), width: 1),
          ),
          child: Text(
            value,
            style: AppTypography.displayMedium.copyWith(
              color: Colors.white,
              fontSize: 22,
              fontFeatures: [const FontFeature.tabularFigures()],
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTypography.labelSmall.copyWith(color: Colors.white70, fontSize: 9),
        ),
      ],
    );
  }

  Widget _buildPreparationItem({required IconData icon, required String title, required String desc}) {
    return GlassCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.emerald.withOpacity(0.15),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(icon, color: AppColors.emerald, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.headingSmall),
                const SizedBox(height: 4),
                Text(desc, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
