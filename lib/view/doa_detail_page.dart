import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';
import '../components/primary_button.dart';
import '../model/doa_model.dart';
import 'package:share_plus/share_plus.dart';

class DoaDetailPage extends StatelessWidget {
  final DoaModel doa;
  const DoaDetailPage({super.key, required this.doa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text("Detail Doa", style: AppTypography.headingMedium),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border, color: AppColors.textPrimary),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Doa berhasil disimpan ke Koleksi Anda", style: AppTypography.bodySmall.copyWith(color: Colors.white)),
                  backgroundColor: AppColors.emerald,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          const AuroraBackground(),
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(doa.doa, style: AppTypography.headingLarge, textAlign: TextAlign.center),
                const SizedBox(height: AppSpacing.xl),
                
                // Arabic card — full
                GlassCard(
                  gradient: AppColors.heroGradient,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      doa.ayat,
                      style: AppTypography.arabicLarge.copyWith(color: AppColors.gold, height: 1.5),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),


                // Terjemahan card
                GlassCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("TERJEMAHAN", style: AppTypography.labelSmall.copyWith(color: AppColors.emerald)),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        doa.artinya,
                        style: AppTypography.bodyLarge.copyWith(color: AppColors.textPrimary, height: 1.8),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),

                // Action row
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.sm,
                  children: [
                    _ActionButton(icon: Icons.share_outlined, label: "Bagikan", onTap: () {
                      Share.share(
                        '"${doa.artinya}"\n\n(${doa.doa}) - Dibagikan via Nashra',
                        subject: 'Doa Harian',
                      );
                    }),
                    _ActionButton(icon: Icons.volume_up_outlined, label: "Dengarkan", onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
                              const SizedBox(width: 12),
                              Expanded(child: Text("Memutar audio ${doa.doa}...", style: AppTypography.bodySmall.copyWith(color: Colors.white), overflow: TextOverflow.ellipsis)),
                            ],
                          ),
                          backgroundColor: AppColors.emerald,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }),
                    _ActionButton(icon: Icons.bookmark_border, label: "Simpan", onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Doa berhasil disimpan ke Koleksi Anda", style: AppTypography.bodySmall.copyWith(color: Colors.white)),
                          backgroundColor: AppColors.emerald,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
                        ),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.emerald),
          borderRadius: BorderRadius.circular(AppRadius.pill),
          color: Colors.transparent,
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.emerald, size: 18),
            const SizedBox(width: 6),
            Text(label, style: AppTypography.labelMedium.copyWith(color: AppColors.emerald)),
          ],
        ),
      ),
    );
  }
}
