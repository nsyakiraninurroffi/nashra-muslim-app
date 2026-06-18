# 🌙 ULTIMATE AGENT PROMPT — Muslim App: "Aurora Sanctuary" Complete Overhaul
## Design × Fix × Animate — Full Production-Grade Rebuild

---

## 🎯 MISSION STATEMENT

You are a senior Flutter engineer and UI/UX specialist. Your task is a **complete, ground-up rebuild of every visual and interactive layer** of this Muslim lifestyle app. The business logic (ViewModel, Repository, Services, Models) is **untouched** — you only rewrite the presentation layer.

The result must feel like a **$10/month premium app** — the kind that gets featured on the App Store. Think: Calm App × Muslim Pro × BeReal's Gen-Z energy. Every screen must be **animated, alive, and breathtakingly beautiful**.

**Two parallel missions:**
1. 🎨 **REDESIGN** — Rebuild the entire UI with the "Aurora Sanctuary" design system
2. 🔧 **FIX** — Repair every broken feature, broken import, broken state

---

## 🎨 DESIGN PHILOSOPHY: "AURORA SANCTUARY"

### The Vision
Imagine a beautiful mosque at 3AM — velvet darkness split by soft emerald-green light from the minarets, warm gold reflecting off marble floors, and the silence of sacred space. **That's the feeling.** Deep, immersive, calm, elegant, distinctly Islamic — yet completely 2025.

### Core Principles
- **Glassmorphism**: Every card is frosted glass — translucent with blur, floating above aurora backgrounds
- **Aurora Gradients**: Subtle animated emerald/teal/green light blobs that slowly drift — not static backgrounds
- **Spring Physics**: Every animation uses spring curves, nothing is linear or `Curves.easeIn`
- **Micro-interactions**: Every tap, swipe, and scroll has a response — haptic + visual
- **Generous space**: Breath-giving padding, nothing cramped
- **Typography contrast**: Ultra-bold Latin headings, beautifully spaced Arabic text

---

## 🎨 DESIGN SYSTEM — "AURORA SANCTUARY TOKENS"

### Step 1: Replace `lib/constants/colors.dart` with this complete file:

```dart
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
```

---

### Step 2: Create `lib/constants/app_styles.dart` (complete):

```dart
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
```

---

### Step 3: Create `lib/constants/app_animations.dart`:

```dart
import 'package:flutter/physics.dart';
import 'package:flutter/material.dart';

class AppAnimations {
  AppAnimations._();

  // Spring configs — the heart of the animation system
  static const SpringDescription gentle = SpringDescription(mass: 1.0, stiffness: 180, damping: 20);
  static const SpringDescription snappy = SpringDescription(mass: 1.0, stiffness: 380, damping: 28);
  static const SpringDescription bouncy = SpringDescription(mass: 1.0, stiffness: 300, damping: 16);

  // Curves
  static const Curve easeOutQuart  = Cubic(0.25, 1.0, 0.5, 1.0);
  static const Curve easeOutExpo   = Cubic(0.16, 1.0, 0.3, 1.0);
  static const Curve easeInOutBack = Cubic(0.68, -0.55, 0.27, 1.55);
  static const Curve smoothDamp    = Cubic(0.4, 0.0, 0.2, 1.0);

  // Durations
  static const Duration microFast  = Duration(milliseconds: 120);
  static const Duration fast       = Duration(milliseconds: 220);
  static const Duration medium     = Duration(milliseconds: 380);
  static const Duration slow       = Duration(milliseconds: 560);
  static const Duration verySlow   = Duration(milliseconds: 900);
  static const Duration aurora     = Duration(seconds: 8);   // aurora drift loop
}
```

---

### Step 4: Replace `lib/constants/app_theme.dart` with:

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';
import 'app_styles.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme => _build();
  static ThemeData get theme => darkTheme;       // alias for compatibility
  static ThemeData get lightTheme => darkTheme;  // alias for compatibility

  static ThemeData _build() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bg,
      primaryColor: AppColors.emerald,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.emerald,
        secondary: AppColors.gold,
        surface: AppColors.bgSurface,
        background: AppColors.bg,
        error: AppColors.error,
        onPrimary: Colors.white,
        onSecondary: AppColors.bg,
        onSurface: AppColors.textPrimary,
        onBackground: AppColors.textPrimary,
      ),

      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: AppColors.bg,
        ),
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          fontSize: 18, fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),

      // Cards
      cardTheme: CardThemeData(
        color: AppColors.bgSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(color: AppColors.borderSubtle),
        ),
        margin: EdgeInsets.zero,
      ),

      // Inputs
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.bgOverlay,
        hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textTertiary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: AppColors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: AppColors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.emerald, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),

      // Tabs
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.emerald,
        unselectedLabelColor: AppColors.textTertiary,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: AppTypography.labelLarge,
        unselectedLabelStyle: AppTypography.labelMedium,
        indicator: UnderlineTabIndicator(
          borderSide: const BorderSide(color: AppColors.emerald, width: 2.5),
          borderRadius: BorderRadius.circular(99),
        ),
      ),

      // Bottom nav
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.bgElevated,
        selectedItemColor: AppColors.emerald,
        unselectedItemColor: AppColors.textTertiary,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // Switches
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected) ? AppColors.emerald : AppColors.textTertiary),
        trackColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
            ? AppColors.emerald.withOpacity(0.3)
            : AppColors.bgOverlay),
      ),

      // Chips
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.bgOverlay,
        selectedColor: AppColors.emerald.withOpacity(0.15),
        labelStyle: AppTypography.labelMedium,
        side: BorderSide(color: AppColors.borderSubtle),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),

      // Text
      textTheme: TextTheme(
        displayLarge:  AppTypography.display,
        displayMedium: AppTypography.displayLarge,
        displaySmall:  AppTypography.displayMedium,
        headlineLarge: AppTypography.headingLarge,
        headlineMedium: AppTypography.headingMedium,
        headlineSmall: AppTypography.headingSmall,
        bodyLarge:     AppTypography.bodyLarge,
        bodyMedium:    AppTypography.bodyMedium,
        bodySmall:     AppTypography.bodySmall,
        labelLarge:    AppTypography.labelLarge,
        labelMedium:   AppTypography.labelMedium,
        labelSmall:    AppTypography.labelSmall,
      ),

      fontFamily: 'Plus Jakarta Sans',

      // Divider
      dividerTheme: DividerThemeData(
        color: AppColors.borderSubtle,
        thickness: 0.5,
        space: 0,
      ),

      // Page transitions
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
```

---

## 🏗️ REUSABLE COMPONENTS — REBUILD THESE FILES

### `lib/components/glass_card.dart` (New — the primary card widget)

```dart
import 'dart:ui';
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final double blurSigma;
  final Color? backgroundColor;
  final Color? borderColor;
  final List<BoxShadow>? shadows;
  final VoidCallback? onTap;
  final Gradient? gradient;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.blurSigma = 12.0,
    this.backgroundColor,
    this.borderColor,
    this.shadows,
    this.onTap,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final r = borderRadius ?? AppRadius.lg;
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: Container(
            padding: padding ?? const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(r),
              gradient: gradient,
              color: gradient == null
                  ? (backgroundColor ?? AppColors.glassLight)
                  : null,
              border: Border.all(
                color: borderColor ?? AppColors.glassBorder,
                width: 1.0,
              ),
              boxShadow: shadows ?? AppShadows.glassCard,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
```

### `lib/components/aurora_background.dart` (New — animated aurora orbs)

```dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_animations.dart';

/// Full-screen animated aurora background.
/// Wrap screen content with Stack and put this as first child.
class AuroraBackground extends StatefulWidget {
  final Widget? child;
  const AuroraBackground({super.key, this.child});

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<AuroraBackground>
    with TickerProviderStateMixin {
  late AnimationController _ctrl1, _ctrl2, _ctrl3;

  @override
  void initState() {
    super.initState();
    _ctrl1 = AnimationController(vsync: this, duration: const Duration(seconds: 9))..repeat(reverse: true);
    _ctrl2 = AnimationController(vsync: this, duration: const Duration(seconds: 13))..repeat(reverse: true);
    _ctrl3 = AnimationController(vsync: this, duration: const Duration(seconds: 7))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl1.dispose(); _ctrl2.dispose(); _ctrl3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: [
        Container(
          width: size.width, height: size.height,
          color: AppColors.bg,
        ),
        // Orb 1 — top left, large emerald
        AnimatedBuilder(
          animation: _ctrl1,
          builder: (_, __) => Positioned(
            top: -80 + 40 * _ctrl1.value,
            left: -60 + 30 * _ctrl1.value,
            child: _AuroraOrb(
              size: 320,
              color: AppColors.aurora2.withOpacity(0.35 + 0.1 * _ctrl1.value),
            ),
          ),
        ),
        // Orb 2 — top right, teal
        AnimatedBuilder(
          animation: _ctrl2,
          builder: (_, __) => Positioned(
            top: 40 - 20 * _ctrl2.value,
            right: -80 + 50 * _ctrl2.value,
            child: _AuroraOrb(
              size: 260,
              color: AppColors.aurora3.withOpacity(0.20 + 0.08 * _ctrl2.value),
            ),
          ),
        ),
        // Orb 3 — bottom center, deep emerald
        AnimatedBuilder(
          animation: _ctrl3,
          builder: (_, __) => Positioned(
            bottom: -40 + 30 * _ctrl3.value,
            left: size.width * 0.3,
            child: _AuroraOrb(
              size: 200,
              color: AppColors.aurora1.withOpacity(0.18 + 0.07 * _ctrl3.value),
            ),
          ),
        ),
        if (widget.child != null) widget.child!,
      ],
    );
  }
}

class _AuroraOrb extends StatelessWidget {
  final double size;
  final Color color;
  const _AuroraOrb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withOpacity(0)],
          stops: const [0.0, 1.0],
        ),
      ),
    );
  }
}
```

### `lib/components/primary_button.dart` (Rebuild):

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../constants/app_animations.dart';

class PrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final double? width;
  final double height;
  final Gradient? gradient;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height = 54,
    this.gradient,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _scaleCtrl = AnimationController(vsync: this, duration: AppAnimations.fast, lowerBound: 0.93, upperBound: 1.0)
      ..value = 1.0;
    _scaleAnim = _scaleCtrl.drive(CurveTween(curve: Curves.easeOut));
  }

  @override
  void dispose() { _scaleCtrl.dispose(); super.dispose(); }

  void _onTapDown(_) { _scaleCtrl.reverse(); HapticFeedback.lightImpact(); }
  void _onTapUp(_)   { _scaleCtrl.forward(); }
  void _onTapCancel() { _scaleCtrl.forward(); }

  @override
  Widget build(BuildContext context) {
    final disabled = widget.isDisabled || widget.isLoading;
    return AnimatedBuilder(
      animation: _scaleAnim,
      builder: (_, child) => Transform.scale(scale: _scaleAnim.value, child: child),
      child: GestureDetector(
        onTapDown: disabled ? null : _onTapDown,
        onTapUp: disabled ? null : _onTapUp,
        onTapCancel: disabled ? null : _onTapCancel,
        onTap: disabled ? null : widget.onTap,
        child: AnimatedOpacity(
          opacity: disabled ? 0.45 : 1.0,
          duration: AppAnimations.fast,
          child: Container(
            width: widget.width ?? double.infinity,
            height: widget.height,
            decoration: BoxDecoration(
              gradient: widget.gradient ?? AppColors.emeraldGradient,
              borderRadius: BorderRadius.circular(AppRadius.pill),
              boxShadow: disabled ? null : AppShadows.emeraldGlow,
            ),
            child: Center(
              child: widget.isLoading
                ? const SizedBox(
                    width: 22, height: 22,
                    child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2.5,
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.icon != null) ...[
                        Icon(widget.icon, color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        widget.label,
                        style: AppTypography.labelLarge.copyWith(
                          color: Colors.white, fontSize: 15, letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
```

### `lib/components/animated_list_item.dart` (New — staggered entry animation):

```dart
import 'package:flutter/material.dart';
import '../constants/app_animations.dart';

/// Wrap list items in this for staggered fade+slide-up entry
class AnimatedListItem extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration baseDelay;

  const AnimatedListItem({
    super.key,
    required this.child,
    this.index = 0,
    this.baseDelay = const Duration(milliseconds: 60),
  });

  @override
  State<AnimatedListItem> createState() => _AnimatedListItemState();
}

class _AnimatedListItemState extends State<AnimatedListItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: AppAnimations.slow);
    _opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0, 0.6, curve: Curves.easeOut)),
    );
    _slide = Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero).animate(
      CurvedAnimation(parent: _ctrl, curve: AppAnimations.easeOutExpo),
    );
    Future.delayed(widget.baseDelay * widget.index, () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, child) => FadeTransition(
        opacity: _opacity,
        child: SlideTransition(position: _slide, child: child),
      ),
      child: widget.child,
    );
  }
}
```

### `lib/components/prayer_time_card.dart` (Rebuild):

```dart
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
```

### `lib/components/app_bottom_nav.dart` (Rebuild — Custom tab bar):

```dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../constants/app_animations.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({super.key, required this.currentIndex, required this.onTap});

  static const _items = [
    _NavItem(icon: Icons.home_rounded, label: 'Beranda'),
    _NavItem(icon: Icons.menu_book_rounded, label: "Qur'an"),
    _NavItem(icon: Icons.access_time_rounded, label: 'Shalat'),
    _NavItem(icon: Icons.volunteer_activism_rounded, label: 'Doa'),
    _NavItem(icon: Icons.person_rounded, label: 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.bgElevated.withOpacity(0.85),
            border: Border(top: BorderSide(color: AppColors.borderSubtle)),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 62,
              child: Row(
                children: List.generate(_items.length, (i) {
                  final isActive = i == currentIndex;
                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        if (i != currentIndex) {
                          HapticFeedback.selectionClick();
                          onTap(i);
                        }
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AnimatedContainer(
                            duration: AppAnimations.fast,
                            curve: AppAnimations.easeOutQuart,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? AppColors.emerald.withOpacity(0.15)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                            ),
                            child: Icon(
                              _items[i].icon,
                              color: isActive ? AppColors.emerald : AppColors.textTertiary,
                              size: 22,
                            ),
                          ),
                          AnimatedDefaultTextStyle(
                            duration: AppAnimations.fast,
                            style: AppTypography.labelSmall.copyWith(
                              color: isActive ? AppColors.emerald : AppColors.textTertiary,
                              letterSpacing: 0.2,
                            ),
                            child: Text(_items[i].label),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}
```

---

## 🔧 FEATURE FIXES — REPAIR ALL BROKEN FUNCTIONALITY

**Fix each of these, one by one, before the screen redesigns:**

### FIX 1 — `main.dart`
- Change `AppTheme.lightTheme` → `AppTheme.darkTheme`
- Remove `const` from `ChatScreen()` instantiation in nav list
- Ensure `ChangeNotifierProvider` is wrapping the app for every ViewModel
- Add `SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark)` in `main()`

### FIX 2 — `lib/view/home_page.dart`
- Fix import: `import '../screens/chat_screen.dart';` (create file if missing, see below)
- Remove `const` keyword from `ChatScreen()` references
- Fix navigation logic — ensure `IndexedStack` or `PageView` properly preserves state between tabs
- Ensure `Consumer<ShalatViewModel>` and `Consumer<QuranViewModel>` are properly mounted

### FIX 3 — `lib/view/qibla_page.dart`
- Add `import 'dart:math' as math;` at top
- Fix `AppColors.primary` (now resolves to `emerald`)
- Ensure compass sensor subscription properly disposes on `deactivate()`
- Add permission check for location before showing compass
- Handle `FlutterCompass.events` stream null safety with `?.listen`

### FIX 4 — `lib/view/shalat_page.dart`
- Fix `AppColors.primary` references
- Ensure `ShalatViewModel` properly loads prayer times on first render
- Add location permission dialog flow before loading prayer times
- Fix null safety on `PrayerSchedule` model properties

### FIX 5 — `lib/view/quran_detail_page.dart`
- Fix `AppColors.primary` references
- Ensure `QuranViewModel.loadSurah(surahNumber)` is called in `initState`
- Fix scroll restoration when navigating back
- Handle empty state when surah data is still loading

### FIX 6 — `lib/view/doa_page.dart` & `lib/view/doa_detail_page.dart`
- Fix `AppColors.primary` references
- Ensure category filter actually filters the doa list
- Fix doa detail navigation passing correct doa object

### FIX 7 — `lib/view/about_page.dart`
- Add `import '../constants/app_styles.dart';`
- Fix all `AppTextStyles.xxx()`, `AppRadius.xxx`, `AppShadows.xxx`, `AppColors.xxx` references

### FIX 8 — `lib/components/custom_card.dart`
- Add `import '../constants/app_styles.dart';`
- Fix `AppSpacing`, `AppRadius`, `AppShadows`, `AppColors.primary` references

### FIX 9 — `lib/constants/app_theme.dart`
- Change `CardTheme(` → `CardThemeData(`
- Change `TabBarTheme(` → `TabBarThemeData(`
- Change `WidgetStateProperty` usage (Flutter 3.19+): replace `MaterialStateProperty` with `WidgetStateProperty`

### FIX 10 — Null Safety across all ViewModels (READ-ONLY — check usage in views only)
Wherever a view calls `vm.someProperty!` with force-unwrap, wrap with null check: `vm.someProperty ?? defaultValue`. Do NOT modify the ViewModel file — only fix the view's rendering logic.

---

## 📱 SCREEN REDESIGNS — AURORA SANCTUARY AESTHETIC

**Global rules for ALL screens:**
- `Scaffold(backgroundColor: AppColors.bg)` everywhere
- Use `AuroraBackground` in hero/header sections
- All cards → `GlassCard` widget
- All lists → wrap items in `AnimatedListItem(index: i)`
- All buttons → `PrimaryButton` or outlined variant
- AppBar: transparent, `CupertinoNavigationBar` feel
- Loading: shimmer (package `shimmer`) — emerald-tinted
- Fonts: `Plus Jakarta Sans` Latin, `Scheherazade New` Arabic

---

### SCREEN: `splash_screen.dart`

```dart
// Full-screen immersive Aurora splash
// 1. AuroraBackground fills screen (animated orbs)
// 2. Center: crescent moon SVG icon in emerald gradient, size 80
// 3. Below icon: "نور" in arabicDisplay, gold
// 4. "Muslim App" in headingLarge, textPrimary
// 5. Bottom: thin emerald LinearProgressIndicator, width 100px, animate 2s
// 6. FadeTransition 800ms on all content
// 7. After 2.5s, navigate via Navigator.pushReplacementNamed
```

### SCREEN: `get_started_page.dart` (Onboarding)

3-page PageView. Per page:
- **Full background**: `AuroraBackground`
- **Top 55%**: Large Lottie or icon illustration, centered, float up animation
- **Bottom 45%**: Frosted GlassCard (bottom sheet style, borderRadius top-only)
  - Bold heading (displayMedium, white)
  - 2-line description (bodyMedium)
  - 3-dot page indicator (emerald active, gray inactive, animated width)
  - `PrimaryButton("Selanjutnya")`
  - `TextButton("Lewati")` — textSecondary

Pages:
1. Masjid/moon icon — "Panduan Shalat Tepat Waktu"
2. Book/quran icon — "Al-Qur'an Lengkap & Terjemahan"
3. Star/AI icon — "Asisten Islami Berbasis AI"

### SCREEN: Auth — `login_page.dart` & `register_page.dart`

```
AuroraBackground (full screen)

Top 40%:
  App logo (crescent, emerald gradient), size 64
  "Selamat Datang" / "Bergabung" — displayMedium, centered
  "Muslim App" tagline — labelSmall, emerald

Bottom 60%: GlassCard with padding lg
  TextField (email) — styled with AppTheme
  TextField (password) — with visibility toggle icon
  [Forgot password link — emerald TextButton] (login only)
  [PrimaryButton — "Masuk" / "Daftar"]
  Divider with "atau"
  [Google Sign-In button — glassMid BG, white border, radiusPill]
  [TextButton — "Belum punya akun? Daftar"]

Error messages: red subtle banner, slide down animation
Loading: PrimaryButton shows spinner
```

### SCREEN: `home_page.dart`

```dart
Scaffold(
  backgroundColor: AppColors.bg,
  bottomNavigationBar: AppBottomNav(...),
  body: CustomScrollView(slivers: [

    // ── HERO SLIVER (collapsible)
    SliverAppBar(
      expandedHeight: 240,
      backgroundColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Stack(children: [
          AuroraBackground(),                    // animated orbs
          // Greeting
          Positioned(bottom: 24, left: 20, right: 20, child:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("As-salamu 'alaykum,", style: labelSmall emerald),
              Text(userName, style: displayMedium white),
              const SizedBox(height: 16),
              // Next prayer countdown card
              GlassCard(child: Row(children: [
                emerald pulsing dot animation,
                Column(text: nextPrayerName + countdown),
                time in displayMedium emerald,
              ])),
            ])
          ),
        ]),
      ),
    ),

    // ── CONTENT
    SliverPadding(padding: EdgeInsets.symmetric(horizontal: 20), sliver: SliverList(children: [

      const SizedBox(height: 24),
      // Date display
      Row(children: [
        hijri date (arabicSmall gold),
        Spacer(),
        gregorian date (labelSmall textSecondary),
      ]),
      const SizedBox(height: 24),

      // Prayer times horizontal scroll
      SectionHeader("Jadwal Shalat Hari Ini"),
      const SizedBox(height: 12),
      SizedBox(height: 130, child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) => AnimatedListItem(index: i, child:
          _PrayerChip(name, time, status)  // compact horizontal card
        ),
      )),
      const SizedBox(height: 28),

      // Ayat of the day
      SectionHeader("Ayat Hari Ini", onSeeAll: () => nav to quran),
      const SizedBox(height: 12),
      AnimatedListItem(index: 0, child: GlassCard(child:
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          arabic text (arabicLarge, gold, right-aligned),
          const SizedBox(height: 12),
          latin text (bodySmall, italic, textSecondary),
          terjemahan (bodyMedium, textPrimary),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: end, children: [
            share icon button (emerald),
            bookmark icon button (emerald),
          ]),
        ]),
      )),
      const SizedBox(height: 28),

      // Feature grid 2x3
      SectionHeader("Fitur Utama"),
      const SizedBox(height: 12),
      GridView.count(
        shrinkWrap: true, physics: NeverScrollableScrollPhysics(),
        crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 12,
        childAspectRatio: 0.85,
        children: [
          AnimatedListItem(index: 0, child: _FeatureCard(icon: menu_book, "Al-Qur'an", emerald)),
          AnimatedListItem(index: 1, child: _FeatureCard(icon: access_time, "Shalat", emerald)),
          AnimatedListItem(index: 2, child: _FeatureCard(icon: explore, "Kiblat", teal)),
          AnimatedListItem(index: 3, child: _FeatureCard(icon: volunteer, "Doa", gold)),
          AnimatedListItem(index: 4, child: _FeatureCard(icon: star, "Asmaul Husna", gold)),
          AnimatedListItem(index: 5, child: _FeatureCard(icon: smart_toy, "AI Chat", emerald)),
        ],
      ),
      const SizedBox(height: 28),

      // Ramadhan banner (conditional — always show for now)
      AnimatedListItem(index: 0, child: GlassCard(
        gradient: heroGradient,
        child: Row(children: [
          moon icon,
          Column(text: "Ramadhan", subtitle),
          Spacer(),
          Icon(chevron_right, emerald),
        ]),
      )),

      const SizedBox(height: 100), // nav bar clearance
    ])),
  ]),
)
```

**`_FeatureCard` inner widget:**
```
GlassCard, tap → navigate
  Center column:
    Container(56x56, borderRadius: radiusLG,
      gradient: emeraldGradient or goldGradient,
      child: Icon(icon, white, 26),
    )
    SizedBox(height: 10)
    Text(label, headingSmall, center, textPrimary)
```

### SCREEN: `quran_page.dart`

```
AuroraBackground (top hero only — 160px)
Hero: "Al-Qur'an Al-Karim" heading + "114 Surah" subtitle

Search bar (GlassCard style, rounded, emerald focus border)

TabBar: "Surah" | "Juz" (emerald indicator)

Surah list — AnimatedListItem per row:
GlassCard per surah:
  Left: [Number badge — emerald bg, white text, 38x38, radiusMD]
  Middle: surah name (headingSmall), subtitle makkiyah/madaniyah + ayat count (bodySmall)
  Right: Arabic name (arabicSmall, gold, right-align)
  Bottom divider: borderSubtle 0.5px

Juz list — same pattern with juz number and range info
```

### SCREEN: `quran_detail_page.dart`

```
AppBar: Surah name + "X Ayat · Makkiyah"
  actions: [bookmark, text size slider toggle, audio]

// Basmalah hero card
GlassCard(gradient: heroGradient):
  "بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ" — arabicDisplay, gold, center

// Ayat list
ListView per ayat (AnimatedListItem):
  Column(crossAxisAlignment: CrossAxisAlignment.stretch):
    // Ayat number badge row
    Row(children: [
      Container(28x28, emerald gradient circle, white number text),
      Spacer(),
      [bookmark icon, share icon, audio icon — small, emerald],
    ])
    const SizedBox(height: 16)
    // Arabic — right-aligned
    Align(alignment: Alignment.centerRight,
      child: Text(arabic, arabicLarge, gold))
    const SizedBox(height: 12)
    // Latin — italic
    Text(latin, bodySmall, italic, textSecondary)
    const SizedBox(height: 8)
    // Translation
    Text(translation, bodyMedium, textPrimary)
    Divider(borderSubtle, height: 32)

// Sticky bottom audio bar (show when audio playing)
Positioned(bottom: 0, child: GlassCard(blur: 20):
  Row: [prev, play/pause, next], slider, surah+ayat label
```

### SCREEN: `shalat_page.dart`

```
Scaffold:
  body: Stack(children: [
    AuroraBackground(),
    CustomScrollView(slivers: [

      // Hero — next prayer countdown
      SliverToBoxAdapter(child: Container(height: 280,
        child: Stack(children: [
          // Aurora gradient overlay
          Positioned.fill(child: DecoratedBox(
            decoration: BoxDecoration(gradient: heroGradient))),
          // Content
          Padding(padding: EdgeInsets.all(24), child:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SafeArea(child: SizedBox()),
              Text("SHALAT SELANJUTNYA", style: labelSmall emerald),
              const SizedBox(height: 4),
              Text(nextPrayerName, style: displayLarge white, letterSpacing: 3),
              Text(nextPrayerTime, style: display emerald),
              const SizedBox(height: 16),
              // Progress bar
              ClipRRect(radiusPill child:
                LinearProgressIndicator(
                  value: progress, // 0.0-1.0
                  backgroundColor: emerald.withOpacity(0.15),
                  color: emerald,
                  minHeight: 4,
                )
              ),
              const SizedBox(height: 8),
              Text("Tersisa $remaining", style: bodyMedium),
              const Spacer(),
              // Location row
              Row(children: [
                Icon(location_on, emerald, 14),
                Text(cityName, labelSmall, emerald),
                Spacer(),
                Text(hijriDate, labelSmall, textSecondary),
              ]),
            ])
          ),
        ])
      )),

      // Prayer list
      SliverPadding(padding: EdgeInsets.all(20), sliver:
        SliverList(delegate: SliverChildBuilderDelegate((_, i) =>
          AnimatedListItem(index: i, child:
            PrayerTimeCard(
              name: prayers[i].name,
              time: prayers[i].time,
              icon: prayers[i].icon,
              status: prayers[i].status,
              onTap: () => nav to prayer_detail_page,
            )
          ),
          childCount: prayers.length,
        )),
      ),
    ]),
  ])
```

### SCREEN: `qibla_page.dart`

```dart
// IMPORTANT: Add at top of file
import 'dart:math' as math;
import 'dart:ui';

// Full-screen immersive compass
Scaffold(
  backgroundColor: AppColors.bg,
  body: Stack(children: [
    AuroraBackground(),
    SafeArea(child: Column(children: [
      // Custom AppBar
      Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12), child:
        Row(children: [
          BackButton(color: emerald),
          Spacer(),
          Text("Arah Kiblat", headingMedium),
          Spacer(),
          SizedBox(width: 40), // balance
        ])
      ),

      Expanded(child: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Compass container
          SizedBox(width: 280, height: 280, child:
            Stack(alignment: Alignment.center, children: [
              // Outer ring — animated rotation with compass heading
              AnimatedBuilder(animation: compassHeading, builder: (_, __) =>
                Transform.rotate(
                  angle: -(compassHeading.value ?? 0) * math.pi / 180,
                  child: CustomPaint(
                    size: Size(280, 280),
                    painter: CompassRingPainter(), // see below
                  ),
                )
              ),
              // Qibla needle — fixed, pointing to qibla direction
              Transform.rotate(
                angle: qiblaAngle * math.pi / 180,
                child: Container(
                  width: 4, height: 130,
                  decoration: BoxDecoration(
                    gradient: emeraldGradient,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // Center dot
              Container(width: 14, height: 14, decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: emerald,
                boxShadow: emeraldGlow,
              )),
            ])
          ),

          const SizedBox(height: 32),
          // Degree display
          Text("${compassDegree.toStringAsFixed(1)}°", style: display.copyWith(color: emerald)),
          Text("Arah saat ini", style: labelSmall),
          const SizedBox(height: 8),
          // Alignment indicator
          if (isAligned) Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(check_circle, success, 16),
            SizedBox(width: 6),
            Text("Arah Kiblat Tepat ✓", style: headingSmall.copyWith(color: success)),
          ]),
        ],
      ))),

      // Bottom info panel
      GlassCard(margin: EdgeInsets.all(20), child:
        Column(children: [
          Row(children: [
            Icon(location_on, emerald, 16),
            SizedBox(width: 8),
            Text(cityName, headingSmall),
          ]),
          SizedBox(height: 8),
          Row(children: [
            _InfoChip("Jarak ke Makkah", "${distance} km"),
            Spacer(),
            _InfoChip("Arah Kiblat", "${qiblaDirection}°"),
          ]),
        ])
      ),
    ])),
  ])
)

// CompassRingPainter — draws tick marks, N/S/E/W labels
// Use math.sin and math.cos for tick positions
class CompassRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    final paint = Paint()
      ..color = AppColors.borderMuted
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // Outer circle
    canvas.drawCircle(center, radius, paint..color = AppColors.borderEmerald..strokeWidth = 1.5);

    // Tick marks every 5 degrees
    for (int deg = 0; deg < 360; deg += 5) {
      final angle = deg * math.pi / 180 - math.pi / 2;
      final isMajor = deg % 45 == 0;
      final tickLen = isMajor ? 14.0 : 7.0;
      final outer = Offset(center.dx + radius * math.cos(angle), center.dy + radius * math.sin(angle));
      final inner = Offset(center.dx + (radius - tickLen) * math.cos(angle), center.dy + (radius - tickLen) * math.sin(angle));
      canvas.drawLine(inner, outer,
        Paint()..color = isMajor ? AppColors.emerald : AppColors.borderSubtle
               ..strokeWidth = isMajor ? 2.0 : 1.0);
    }

    // N S E W labels — handled in widget layer with Positioned text
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
```

### SCREEN: `doa_page.dart`

```
AuroraBackground (hero 140px)
Hero: "Kumpulan Doa" + subtitle

Search bar (GlassCard style, emerald focus)

Category chip row (horizontal scroll):
  "Semua" | "Pagi & Petang" | "Makan" | "Tidur" | "Perjalanan" | "Lainnya"
  Active chip: emeraldGradient bg, white text
  Inactive: borderSubtle outline, textSecondary

ListView of AnimatedListItem(GlassCard):
  ┌─────────────────────────────────────────────┐
  │  [🤲 icon emerald 40x40 rounded]           │
  │  Doa Sebelum Makan          Arabic preview  │
  │  Kategori chip              [🔖] [📤]      │
  └─────────────────────────────────────────────┘
  Tap → navigate to doa_detail_page with doa object
```

### SCREEN: `doa_detail_page.dart`

```
AppBar: doa name + bookmark toggle
body: SingleChildScrollView, padding: horizontal 20

// Arabic card — full
GlassCard(gradient: heroGradient):
  Align(right): Text(arabic, arabicDisplay, gold)

// Latin card
GlassCard:
  Label "LATIN" (labelSmall, emerald)
  Text(latin, bodyLarge, italic, textSecondary)

// Terjemahan card
GlassCard:
  Label "TERJEMAHAN" (labelSmall, emerald)
  Text(terjemahan, bodyLarge, textPrimary, height 1.8)

// Action row
Row: [
  OutlinedButton(icon: share, "Bagikan"),
  OutlinedButton(icon: volume_up, "Dengarkan"),
  OutlinedButton(icon: bookmark, "Simpan"),
]
All outlined buttons: emerald color, radiusPill
```

### SCREEN: `asmaul_husna_page.dart`

```
AppBar: "Asmaul Husna" + "99 Nama Allah"

Search bar

GridView(2 columns, spacing 12):
  AnimatedListItem(index: i, child:
    GlassCard(onTap: showBottomSheet):
      Column(center):
        Text(arabic, arabicLarge, gold, center)
        Divider(emerald, height: 20)
        Text(latinName, headingSmall, center)
        Text(meaning, bodySmall, center, textSecondary, maxLines: 2)
        SizedBox(height: 6)
        Container(badge: "No. ${i+1}", emerald, radiusPill, labelSmall)
  )

// Bottom sheet on tap:
GlassCard inside DraggableScrollableSheet:
  Full Arabic name (arabicDisplay, gold, center)
  Full Latin name (headingLarge, center)
  Full meaning (bodyLarge, center, height 1.8)
  Close button
```

### SCREEN: `ramadhan_page.dart`

```
AuroraBackground (full)
body: CustomScrollView:

  SliverToBoxAdapter: Hero banner
    GlassCard(gradient: heroGradient, height: 200):
      Crescent+star icon (gold, 60px)
      "رمضان كريم" (arabicDisplay, gold)
      "Ramadhan Kareem" (headingMedium, white)
      Countdown: "X hari X jam X menit" (labelLarge, emeraldSoft)

  SliverPadding: Content
    SectionHeader "Imsakiyah"
    Imsakiyah table: GlassCard with Table widget
      Header row: emerald bg, "Tanggal" | "Sahur" | "Imsak" | "Buka"
      Today row: emerald.withOpacity(0.15) bg, bold text
      Other rows: transparent bg, normal text

    SectionHeader "Panduan Ramadhan"
    3 cards: "Niat Puasa" | "Doa Buka Puasa" | "Sholat Tarawih"
    Each: GlassCard with Arabic text preview + see detail button

    SectionHeader "Tips Ramadhan"
    Horizontal scroll list of tip cards
```

### SCREEN: `chat_screen.dart` (lib/screens/ — CREATE OR REBUILD THIS FILE)

**This file MUST be created/rebuilt in full. Bind to `ChatViewModel`.**

Key UI elements:

```dart
// Scaffold structure
Scaffold(
  backgroundColor: AppColors.bg,
  body: Stack(children: [
    AuroraBackground(),  // subtle aurora behind chat

    Column(children: [
      // Custom AppBar
      _buildAppBar(),     // see component spec below
      // Message list
      Expanded(child: _buildMessageList()),
      // Input bar
      _buildInputBar(),
    ]),
  ])
)

// App bar spec:
Container(glassMid bg, borderBottom borderSubtle):
  SafeArea(bottom: false):
    Row:
      BackButton (emerald)
      SizedBox(width: 12)
      // AI Avatar — animated shimmer
      Container(40x40, circle, emeraldGradient):
        Icon(auto_awesome, white, 20)
      SizedBox(width: 12)
      Column:
        Text("Asisten Islami", headingSmall)
        Row: animated green dot + Text("Online", labelSmall, emeraldSoft)
      Spacer()
      IconButton(info_outline, emerald)

// Message list:
ListView.builder(
  reverse: false,
  itemCount: messages.length + (isLoading ? 1 : 0),
  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  itemBuilder: (_, i) {
    if (i == messages.length) return _TypingIndicator();
    return AnimatedListItem(
      index: i,
      child: _MessageBubble(msg: messages[i]),
    );
  }
)

// Message bubble spec:
// USER — right-aligned
Align(alignment: Alignment.centerRight,
  child: Container(
    margin: EdgeInsets.only(bottom: 12, left: 60),
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      gradient: emeraldGradient,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(18),
        topRight: Radius.circular(18),
        bottomLeft: Radius.circular(18),
        bottomRight: Radius.circular(4),
      ),
      boxShadow: emeraldGlow,
    ),
    child: Text(message.text, bodyMedium.copyWith(color: white)),
  )
)

// AI — left-aligned
Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
  Container(32x32, circle, emeraldGradient, Icon(auto_awesome, white, 16)),
  SizedBox(width: 10),
  Flexible(child: Container(
    margin: EdgeInsets.only(bottom: 12, right: 60),
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      color: AppColors.bgElevated,
      border: Border.all(color: borderSubtle),
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(4),
        topRight: Radius.circular(18),
        bottomLeft: Radius.circular(18),
        bottomRight: Radius.circular(18),
      ),
      boxShadow: card,
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("Nur AI", labelSmall.copyWith(color: emerald)),
      SizedBox(height: 4),
      // Parse markdown-like bold text in response
      Text(message.text, bodyMedium.copyWith(color: textPrimary)),
    ]),
  )),
])

// Typing indicator — 3 bouncing emerald dots (same as before but emerald color)

// Input bar (glassmorphism):
ClipRect(child: BackdropFilter(blur: 20x20, child:
  Container(color: bgElevated.withOpacity(0.85), border top borderSubtle,
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10) + bottom safe area,
    child: Row(children: [
      Expanded(child: TextField(
        style: bodyMedium.copyWith(color: textPrimary),
        decoration: InputDecoration(
          hintText: "Tanya seputar Islam...",
          fillColor: bgOverlay,
          filled: true,
          border: OutlineInputBorder(radiusPill, borderSide.none),
          focusedBorder: OutlineInputBorder(radiusPill, BorderSide(emerald, 1.5)),
          contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
        maxLines: 5, minLines: 1,
      )),
      SizedBox(width: 10),
      // Send button
      GestureDetector(onTap: sendMessage,
        child: Container(48x48, circle,
          decoration: BoxDecoration(
            gradient: isLoading ? null : emeraldGradient,
            color: isLoading ? bgOverlay : null,
            boxShadow: isLoading ? null : emeraldGlow,
          ),
          child: Icon(
            isLoading ? hourglass_top_rounded : send_rounded,
            color: white, size: 20,
          ),
        )
      ),
    ])
  )
))

// Empty state (when no messages):
Column(center):
  Container(80x80, circle, heroGradient bg):
    Icon(mosque_rounded, white, 40)
  SizedBox(height: 24)
  Text("Tanya Apa Saja", displayMedium)
  Text("Asisten AI Islami siap membantu", bodyMedium, center)
  SizedBox(height: 32)
  // Suggested question chips
  Wrap(spacing: 8, runSpacing: 8,
    children: suggestedQuestions.map((q) =>
      GestureDetector(onTap: () => sendMessage(q),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: bgOverlay,
            border: Border.all(color: borderEmerald),
            borderRadius: BorderRadius.circular(radiusPill),
          ),
          child: Text(q, labelMedium.copyWith(color: emeraldSoft)),
        )
      )
    ).toList()
  )
```

**Bind to ChatViewModel:**
```dart
// Access via context.watch<ChatViewModel>()
// Properties needed: messages (List<ChatMessage>), isLoading (bool)
// Methods needed: sendMessage(String text)
// ChatMessage: text (String), isUser (bool)
// Adjust property names to match actual ChatViewModel implementation
```

### SCREEN: `profile_page.dart`

```
AuroraBackground (hero top 200px)

Hero section:
  CircleAvatar(radius: 46, emerald border 2.5px)
    default: Icon(person, textSecondary) on bgOverlay bg
  SizedBox(height: 12)
  Text(displayName, headingLarge, center)
  Text(email, bodySmall, textSecondary, center)
  SizedBox(height: 8)
  OutlinedButton(emerald, radiusPill, "Edit Profil", small)

Content: ListView:
  SizedBox(height: 24)

  // Settings section
  _SettingsSection("Preferensi", [
    _SettingsTile(Icons.notifications_rounded, "Notifikasi Shalat", trailing: Switch),
    _SettingsTile(Icons.dark_mode_rounded,     "Mode Gelap",        trailing: Switch),
    _SettingsTile(Icons.language_rounded,      "Metode Hisab",      trailing: chevron),
    _SettingsTile(Icons.language_rounded,      "Bahasa",            trailing: chevron),
  ]),

  SizedBox(height: 16),

  _SettingsSection("Akun", [
    _SettingsTile(Icons.email_rounded,    "Ubah Email",    trailing: chevron),
    _SettingsTile(Icons.lock_rounded,     "Ubah Password", trailing: chevron),
  ]),

  SizedBox(height: 16),

  _SettingsSection("Lainnya", [
    _SettingsTile(Icons.info_rounded,    "Versi Aplikasi", trailing: Text("1.0.0", labelSmall)),
    _SettingsTile(Icons.star_rounded,    "Beri Rating",    trailing: chevron),
    _SettingsTile(Icons.share_rounded,   "Bagikan Aplikasi", trailing: chevron),
    _SettingsTile(Icons.support_rounded, "Hubungi Kami",   trailing: chevron),
  ]),

  SizedBox(height: 24),

  // Logout button
  Padding(horizontal: 20, child: OutlinedButton(
    style: outlined, error color border,
    "Keluar dari Akun", Icon(logout, error),
    onTap: () => showDialog(confirm logout),
  )),

  SizedBox(height: 40),

// _SettingsSection widget:
// GlassCard with Column of _SettingsTile rows, dividers between

// _SettingsTile widget:
// ListTile style:
// leading: Container(38x38, bgOverlay, borderRadius: radiusMD, Icon(icon, emerald, 18))
// title: headingSmall
// trailing: whatever widget is passed
```

---

## 📦 PUBSPEC.YAML ADDITIONS

Add these packages (only if not already present):

```yaml
dependencies:
  # Fonts
  google_fonts: ^6.2.1

  # Animation
  flutter_animate: ^4.5.0    # easy declarative animations

  # UI utilities
  shimmer: ^3.0.0             # skeleton loading
  cached_network_image: ^3.3.1

  # Already should be present (verify):
  # provider, firebase_auth, cloud_firestore, adhan,
  # flutter_compass, geolocator, sensors_plus,
  # google_generative_ai, hijri, share_plus, url_launcher
```

Add to `flutter:` section:
```yaml
  fonts:
    - family: Plus Jakarta Sans
      fonts:
        - asset: fonts/PlusJakartaSans-Regular.ttf
        - asset: fonts/PlusJakartaSans-Medium.ttf   weight: 500
        - asset: fonts/PlusJakartaSans-SemiBold.ttf weight: 600
        - asset: fonts/PlusJakartaSans-Bold.ttf     weight: 700
        - asset: fonts/PlusJakartaSans-ExtraBold.ttf weight: 800
        - asset: fonts/PlusJakartaSans-Black.ttf    weight: 900
    - family: Scheherazade New
      fonts:
        - asset: fonts/ScheherazadeNew-Regular.ttf
        - asset: fonts/ScheherazadeNew-Bold.ttf     weight: 700
```

**Then run:**
```bash
# Download fonts manually to assets/fonts/ or use google_fonts package
# If using google_fonts package, remove the local font declarations above
# and import like: import 'package:google_fonts/google_fonts.dart';
# Then in AppTypography: fontFamily: GoogleFonts.plusJakartaSans().fontFamily

flutter pub get
```

---

## ✅ EXECUTION ORDER

Run each step in sequence. Do not proceed if a step fails.

```
PHASE 1 — CONSTANTS (no dependencies)
  1.  lib/constants/colors.dart           ← Full replace
  2.  lib/constants/app_styles.dart       ← Full replace (AppTypography + AppTextStyles + AppRadius + AppSpacing + AppShadows)
  3.  lib/constants/app_animations.dart   ← New file
  4.  lib/constants/app_theme.dart        ← Full replace

PHASE 2 — COMPONENTS (depends on constants)
  5.  lib/components/aurora_background.dart ← New file
  6.  lib/components/glass_card.dart        ← New file
  7.  lib/components/animated_list_item.dart ← New file
  8.  lib/components/primary_button.dart    ← Full replace
  9.  lib/components/prayer_time_card.dart  ← Full replace
  10. lib/components/app_bottom_nav.dart    ← Full replace
  11. lib/components/custom_card.dart       ← Add imports, fix references

PHASE 3 — FEATURE FIXES (depends on constants)
  12. main.dart                ← Fix theme reference, ChatScreen const
  13. lib/view/qibla_page.dart ← Add math import, fix AppColors refs
  14. lib/view/about_page.dart ← Add app_styles import, fix refs
  15. lib/view/shalat_page.dart     ← Fix refs + null safety
  16. lib/view/profile_page.dart    ← Fix refs
  17. lib/view/ramadhan_page.dart   ← Fix refs
  18. lib/view/doa_page.dart        ← Fix refs + filter logic
  19. lib/view/doa_detail_page.dart ← Fix refs
  20. lib/view/asmaul_husna_page.dart ← Fix refs
  21. lib/view/quran_detail_page.dart ← Fix refs + loading state

PHASE 4 — SCREEN REDESIGNS (depends on all components)
  22. lib/screens/splash_screen.dart
  23. lib/screens/get_started_page.dart
  24. Auth pages (login, register)
  25. lib/view/home_page.dart
  26. lib/view/quran_page.dart
  27. lib/view/quran_detail_page.dart
  28. lib/view/shalat_page.dart
  29. lib/view/prayer_detail_page.dart
  30. lib/view/qibla_page.dart
  31. lib/view/doa_page.dart
  32. lib/view/doa_detail_page.dart
  33. lib/view/asmaul_husna_page.dart
  34. lib/view/ramadhan_page.dart
  35. lib/view/profile_page.dart
  36. lib/screens/chat_screen.dart   ← CREATE/REBUILD

PHASE 5 — FINAL
  37. pubspec.yaml — add packages + fonts
  38. flutter pub get
  39. flutter analyze              ← Must show 0 errors
  40. flutter build apk --debug   ← Must succeed
```

---

## 🎯 DEFINITION OF DONE

The task is 100% complete when ALL of these pass:

**Compile:**
- [ ] `flutter analyze` → **zero errors, zero warnings**
- [ ] `flutter build apk` → **succeeds without errors**
- [ ] App launches on device without crash

**Features working:**
- [ ] Auth: login, register, logout work end-to-end
- [ ] Home: prayer countdown updates, ayat of day loads
- [ ] Quran: surah list loads, tapping opens detail with all ayat
- [ ] Shalat: prayer times load based on GPS location
- [ ] Kiblat: compass rotates with device, qibla direction shown
- [ ] Doa: list loads, categories filter correctly, detail opens
- [ ] Asmaul Husna: 99 names load in grid, tap shows bottom sheet
- [ ] Ramadhan: page loads and displays content
- [ ] Chat: messages send and receive from Gemini AI
- [ ] Profile: settings visible, logout works

**Design quality:**
- [ ] Aurora animated background visible on splash + home + hero sections
- [ ] GlassCard used for all content cards (frosted glass feel)
- [ ] Staggered AnimatedListItem entry on all lists
- [ ] PrimaryButton scale-press animation on all CTAs
- [ ] AppBottomNav with emerald active indicator on all main tabs
- [ ] Arabic text uses Scheherazade New font, gold color, right-aligned
- [ ] No hardcoded colors — only AppColors references
- [ ] No hardcoded sizes — only AppSpacing/AppRadius references

**The final visual impression:**
Running the app should feel like opening a premium, globally-polished Islamic lifestyle app. Deep emerald aurora on black — elegant, alive, distinctly Muslim, unmistakably Gen-Z premium.

---

*Begin immediately with PHASE 1, Step 1: `lib/constants/colors.dart`*
*Do not stop until all 40 steps are checked off and the Definition of Done is fully met.*
