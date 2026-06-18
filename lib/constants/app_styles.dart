import 'package:flutter/material.dart';
import 'colors.dart';

// ─── TYPOGRAPHY ──────────────────────────────────────────────────────────────
class AppTypography {
  AppTypography._();

  // Display — hero numbers, big moments
  static const TextStyle display = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 48, fontWeight: FontWeight.w900,
    color: AppColors.textPrimary, letterSpacing: -2.0, height: 1.0,
  );

  static const TextStyle displayLarge = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 36, fontWeight: FontWeight.w800,
    color: AppColors.textPrimary, letterSpacing: -1.0,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 28, fontWeight: FontWeight.w700,
    color: AppColors.textPrimary, letterSpacing: -0.5,
  );

  // Headings
  static const TextStyle headingLarge = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 22, fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingMedium = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 18, fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingSmall = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 15, fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Body
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 16, fontWeight: FontWeight.w400,
    color: AppColors.textPrimary, height: 1.6,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 14, fontWeight: FontWeight.w400,
    color: AppColors.textSecondary, height: 1.6,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 12, fontWeight: FontWeight.w400,
    color: AppColors.textSecondary, height: 1.5,
  );

  // Labels
  static const TextStyle labelLarge = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 14, fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 12, fontWeight: FontWeight.w600,
    color: AppColors.textSecondary, letterSpacing: 0.5,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 10, fontWeight: FontWeight.w700,
    color: AppColors.textTertiary, letterSpacing: 1.5,
    decoration: TextDecoration.none,
  );

  // Arabic
  static const TextStyle arabicDisplay = TextStyle(
    fontFamily: 'Scheherazade New',
    fontSize: 36, fontWeight: FontWeight.w700,
    color: AppColors.textArabic, height: 2.0,
  );

  static const TextStyle arabicLarge = TextStyle(
    fontFamily: 'Scheherazade New',
    fontSize: 28, fontWeight: FontWeight.w600,
    color: AppColors.textArabic, height: 2.2,
  );

  static const TextStyle arabicBody = TextStyle(
    fontFamily: 'Scheherazade New',
    fontSize: 22, fontWeight: FontWeight.w400,
    color: AppColors.textPrimary, height: 2.0,
  );

  static const TextStyle arabicSmall = TextStyle(
    fontFamily: 'Scheherazade New',
    fontSize: 18, fontWeight: FontWeight.w400,
    color: AppColors.textPrimary, height: 1.8,
  );
}

// ─── WRAPPER CLASS (backward-compat for files that call AppTextStyles.xxx(color)) ─
class AppTextStyles {
  AppTextStyles._();

  static TextStyle heading1([Color? c]) =>
      AppTypography.displayLarge.copyWith(color: c);
  static TextStyle heading2([Color? c]) =>
      AppTypography.headingLarge.copyWith(color: c);
  static TextStyle heading3([Color? c]) =>
      AppTypography.headingMedium.copyWith(color: c);
  static TextStyle bodyMedium([Color? c]) =>
      AppTypography.labelLarge.copyWith(color: c);
  static TextStyle body([Color? c]) =>
      AppTypography.bodyMedium.copyWith(color: c ?? AppColors.textSecondary);
  static TextStyle bodySmall([Color? c]) =>
      AppTypography.bodySmall.copyWith(color: c ?? AppColors.textSecondary);
  static TextStyle caption([Color? c]) =>
      AppTypography.labelSmall.copyWith(color: c ?? AppColors.textTertiary);
}

// ─── RADIUS ───────────────────────────────────────────────────────────────────
class AppRadius {
  AppRadius._();
  static const double xs   = 6.0;
  static const double sm   = 10.0;
  static const double md   = 14.0;
  static const double lg   = 20.0;
  static const double xl   = 28.0;
  static const double xxl  = 40.0;
  static const double pill = 999.0;
}

// ─── SPACING ──────────────────────────────────────────────────────────────────
class AppSpacing {
  AppSpacing._();
  static const double xs   = 4.0;
  static const double sm   = 8.0;
  static const double md   = 16.0;
  static const double lg   = 24.0;
  static const double xl   = 32.0;
  static const double xxl  = 48.0;
  static const double xxxl = 64.0;
}

// ─── SHADOWS & GLOWS ─────────────────────────────────────────────────────────
class AppShadows {
  AppShadows._();

  static final List<BoxShadow> card = [
    BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 6)),
    BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6,  offset: const Offset(0, 2)),
  ];

  static final List<BoxShadow> elevated = [
    BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 30, offset: const Offset(0, 12)),
  ];

  static final List<BoxShadow> emeraldGlow = [
    BoxShadow(color: AppColors.emerald.withOpacity(0.35), blurRadius: 24, spreadRadius: 0),
    BoxShadow(color: AppColors.emerald.withOpacity(0.15), blurRadius: 48, spreadRadius: 4),
  ];

  static final List<BoxShadow> goldGlow = [
    BoxShadow(color: AppColors.gold.withOpacity(0.30), blurRadius: 20, spreadRadius: 0),
    BoxShadow(color: AppColors.gold.withOpacity(0.12), blurRadius: 40, spreadRadius: 4),
  ];

  static final List<BoxShadow> glassCard = [
    BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 4)),
    BoxShadow(color: AppColors.emerald.withOpacity(0.06), blurRadius: 32, offset: const Offset(0, 0)),
  ];
}
