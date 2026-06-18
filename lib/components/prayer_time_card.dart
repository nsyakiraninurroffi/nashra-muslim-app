import 'dart:ui';
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';

enum PrayerStatus { past, next, upcoming }

class PrayerTimeCard extends StatelessWidget {
  final String name;
  final String time;
  final IconData icon;
  final PrayerStatus status;
  final VoidCallback? onTap;

  const PrayerTimeCard({
    super.key,
    required this.name,
    required this.time,
    required this.icon,
    this.status = PrayerStatus.upcoming,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isNext = status == PrayerStatus.next;
    final isPast = status == PrayerStatus.past;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          gradient: isNext ? AppColors.heroGradient : null,
          color: isNext ? null : AppColors.bgSurface,
          border: Border.all(
            color: isNext ? AppColors.emerald : AppColors.borderSubtle,
            width: isNext ? 1.5 : 1.0,
          ),
          boxShadow: isNext ? AppShadows.emeraldGlow : AppShadows.card,
        ),
        child: Opacity(
          opacity: isPast ? 0.45 : 1.0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isNext
                        ? AppColors.emerald.withOpacity(0.2)
                        : AppColors.bgOverlay,
                    border: isNext
                        ? Border.all(color: AppColors.emerald.withOpacity(0.4))
                        : null,
                  ),
                  child: Icon(icon,
                    color: isNext ? AppColors.emerald : AppColors.textTertiary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: AppTypography.headingSmall.copyWith(
                        color: isNext ? AppColors.textPrimary : AppColors.textSecondary,
                      )),
                      if (isNext)
                        Text('Berikutnya', style: AppTypography.labelSmall.copyWith(
                          color: AppColors.emeraldSoft, letterSpacing: 1.0,
                        )),
                    ],
                  ),
                ),
                Text(
                  time,
                  style: AppTypography.displayMedium.copyWith(
                    fontSize: isNext ? 22 : 18,
                    color: isNext ? AppColors.emerald : AppColors.textSecondary,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
