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
