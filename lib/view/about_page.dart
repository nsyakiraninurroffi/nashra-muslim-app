import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/custom_card.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: Text('Tentang Aplikasi', style: AppTextStyles.heading3(Colors.white)),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 48),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: AppColors.headerGradient,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.gold.withOpacity(0.12),
                      border: Border.all(color: AppColors.gold, width: 2),
                    ),
                    child: Image.asset(
                      'assets/images/logo_nashra.png',
                      width: 70,
                      height: 70,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.mosque_rounded,
                        color: AppColors.gold,
                        size: 50,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Nashra',
                    style: GoogleFonts.playfairDisplay(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  Text(
                    'Muslim App',
                    style: AppTextStyles.heading3(AppColors.gold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '"My Salah Friend"',
                    style: AppTextStyles.body(Colors.white.withOpacity(0.6))
                        .copyWith(fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      border: Border.all(color: AppColors.gold.withOpacity(0.3)),
                    ),
                    child: Text('Versi 1.0.0',
                        style: AppTextStyles.caption(AppColors.goldSoft)),
                  ),
                ],
              ),
            ),

            // Info cards
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _InfoCard(
                    icon: Icons.info_outline_rounded,
                    title: 'Deskripsi',
                    content:
                        'Nashra adalah aplikasi kehidupan Islami modern yang menggabungkan fitur ibadah tradisional dengan teknologi AI untuk pengalaman yang lebih cerdas dan interaktif.',
                  ),
                  const SizedBox(height: 12),
                  _InfoCard(
                    icon: Icons.star_outline_rounded,
                    title: 'Fitur Utama',
                    content:
                        '• Jadwal Waktu Sholat (API)\n• Al-Quran Digital dengan Terjemahan\n• Doa-Doa Harian\n• Arah Kiblat (Kompas)\n• Asmaul Husna (99 Nama Allah)\n• Ramadhan Tracker\n• Nashra AI (Chatbot Islam)',
                  ),
                  const SizedBox(height: 12),
                  _InfoCard(
                    icon: Icons.developer_mode_rounded,
                    title: 'Teknologi',
                    content:
                        '• Flutter (Mobile App)\n• MVVM Architecture\n• Provider (State Management)\n• Google Gemini API (AI)\n• REST API Integration',
                  ),
                  const SizedBox(height: 12),
                  _InfoCard(
                    icon: Icons.language_rounded,
                    title: 'API yang Digunakan',
                    content:
                        '• api.myquran.com — Jadwal Sholat\n• equran.id — Al-Quran Digital\n• doa-doa-api-ahmadramadhan — Doa Harian\n• Google Generative AI — Chatbot',
                  ),
                  const SizedBox(height: 12),
                  _InfoCard(
                    icon: Icons.people_outline_rounded,
                    title: 'Dikembangkan Oleh',
                    content: 'Tim Nashra Developer\n© 2025 Nashra App',
                  ),
                  const SizedBox(height: 24),

                  // Bismillah footer
                  CustomCard(
                    gradient: const LinearGradient(colors: AppColors.headerGradient),
                    border: Border.all(color: AppColors.gold.withOpacity(0.3)),
                    shadows: AppShadows.elevated,
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text(
                          'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            height: 1.8,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '"Dengan Menyebut Nama Allah Yang Maha Pengasih Lagi Maha Penyayang"',
                          style: AppTextStyles.bodySmall(Colors.white.withOpacity(0.5))
                              .copyWith(fontStyle: FontStyle.italic),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  const _InfoCard({required this.icon, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(icon, color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 10),
              Text(title,
                  style: AppTextStyles.bodyMedium(AppColors.primary)),
            ],
          ),
          const SizedBox(height: 10),
          Text(content, style: AppTextStyles.body(AppColors.textMid).copyWith(height: 1.7)),
        ],
      ),
    );
  }
}