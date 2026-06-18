import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── BACKGROUNDS ────────────────────────────────────────────────────────────
  /// True deep dark — almost black, the "sanctuary" base
  static const Color bg          = Color(0xFF060810);
  static const Color bgSurface   = Color(0xFF0C1018);  // cards base
  static const Color bgElevated  = Color(0xFF111827);  // modals, bottom sheets
  static const Color bgOverlay   = Color(0xFF1A2332);  // input fills, chips

  // ── AURORA GLOW COLORS ─────────────────────────────────────────────────────
  /// Primary aurora — Islamic emerald
  static const Color aurora1     = Color(0xFF064E3B);  // deep emerald
  static const Color aurora2     = Color(0xFF065F46);  // mid emerald
  static const Color aurora3     = Color(0xFF0F766E);  // teal-emerald
  static const Color auroraGlow  = Color(0xFF10B981);  // bright glow tip

  // ── ACCENT COLORS ──────────────────────────────────────────────────────────
  /// Primary emerald — buttons, active states, links
  static const Color emerald     = Color(0xFF10B981);
  static const Color emeraldDark = Color(0xFF059669);
  static const Color emeraldSoft = Color(0xFF34D399);

  /// Gold — Arabic text, decorative, premium highlights
  static const Color gold        = Color(0xFFF59E0B);
  static const Color goldLight   = Color(0xFFFBBF24);
  static const Color goldSoft    = Color(0xFFD97706);
  static const Color goldMuted   = Color(0xFF92400E);

  // ── ALIASES ────────────────────────────────────────────────────────────────
  static const Color primary     = emerald;     // main interactive color
  static const Color secondary   = gold;         // decorative / accent
  static const Color background  = bg;
  static const Color surface     = bgSurface;
  static const Color surfaceElevated = bgElevated;

  // ── TEXT ───────────────────────────────────────────────────────────────────
  static const Color textPrimary   = Color(0xFFF8FAFC);  // near-white, warm
  static const Color textSecondary = Color(0xFF94A3B8);  // muted slate
  static const Color textTertiary  = Color(0xFF475569);  // very muted
  static const Color textMid       = Color(0xFFCBD5E1);  // mid-brightness
  static const Color textArabic    = Color(0xFFFBBF24);  // gold for Arabic

  // ── SEMANTIC ───────────────────────────────────────────────────────────────
  static const Color success  = Color(0xFF10B981);
  static const Color warning  = Color(0xFFF59E0B);
  static const Color error    = Color(0xFFEF4444);
  static const Color info     = Color(0xFF3B82F6);

  // ── BORDERS & DIVIDERS ─────────────────────────────────────────────────────
  static const Color borderSubtle  = Color(0x1AFFFFFF);   // 10% white
  static const Color borderMuted   = Color(0x26FFFFFF);   // 15% white
  static const Color borderEmerald = Color(0x3310B981);   // 20% emerald
  static const Color borderGold    = Color(0x33F59E0B);   // 20% gold

  // ── GLASSMORPHISM ──────────────────────────────────────────────────────────
  static const Color glassLight = Color(0x0DFFFFFF);   // 5% white
  static const Color glassMid   = Color(0x1AFFFFFF);   // 10% white
  static const Color glassBorder = Color(0x1AFFFFFF);  // 10% white border

  // ── GRADIENTS ──────────────────────────────────────────────────────────────
  static const LinearGradient emeraldGradient = LinearGradient(
    colors: [Color(0xFF059669), Color(0xFF10B981), Color(0xFF34D399)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFD97706), Color(0xFFF59E0B), Color(0xFFFBBF24)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient auroraBackground = LinearGradient(
    colors: [Color(0xFF060810), Color(0xFF081015), Color(0xFF060810)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF111827), Color(0xFF0C1018)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF064E3B), Color(0xFF060810)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // For pages that still reference headerGradient as a List<Color>
  static const List<Color> headerGradient = [Color(0xFF064E3B), Color(0xFF060810)];
}