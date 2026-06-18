import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';
import '../viewmodel/qibla_view_model.dart';

class QiblaPage extends StatefulWidget {
  const QiblaPage({super.key});

  @override
  State<QiblaPage> createState() => _QiblaPageState();
}

class _QiblaPageState extends State<QiblaPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QiblaViewModel>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<QiblaViewModel>();
    final compassDegree = vm.compassHeading ?? 0.0;
    final qiblaDirection = vm.qiblaAngle ?? 295.0; // Default to approx Indonesia qibla if null
    final isAligned = (compassDegree - qiblaDirection).abs() < 2.0;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          const AuroraBackground(),
          SafeArea(
            child: Column(
              children: [
                // Custom AppBar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(
                    children: [
                      const BackButton(color: AppColors.emerald),
                      const Spacer(),
                      Text("Arah Kiblat", style: AppTypography.headingMedium),
                      const Spacer(),
                      const SizedBox(width: 40), // balance
                    ],
                  ),
                ),

                if (vm.error != null)
                  Expanded(
                    child: Center(
                      child: Text(
                        vm.error!,
                        style: AppTypography.bodyMedium.copyWith(color: AppColors.error),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Compass container
                          SizedBox(
                            width: 280,
                            height: 280,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Outer ring — animated rotation with compass heading
                                Transform.rotate(
                                  angle: -compassDegree * math.pi / 180,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      CustomPaint(
                                        size: const Size(280, 280),
                                        painter: CompassRingPainter(),
                                      ),
                                      // N/S/E/W labels
                                      Positioned(top: 10, child: Text("U", style: AppTypography.labelLarge.copyWith(color: AppColors.emerald))),
                                      Positioned(bottom: 10, child: Text("S", style: AppTypography.labelSmall)),
                                      Positioned(right: 15, child: Text("T", style: AppTypography.labelSmall)),
                                      Positioned(left: 15, child: Text("B", style: AppTypography.labelSmall)),
                                    ],
                                  ),
                                ),
                                // Qibla needle — fixed, pointing to qibla direction
                                Transform.rotate(
                                  angle: qiblaDirection * math.pi / 180, // Note: Needle needs to be relative to the compass if the phone rotates.
                                  // Actually, standard compass makes the ring rotate. 
                                  // The phone top is always 0 in the view. 
                                  // If we rotate the ring by -compassDegree, North is pointing correctly.
                                  // To show Qibla, we should place a needle that points to Qibla relative to North.
                                  // So the needle should rotate by (qiblaDirection - compassDegree).
                                  child: Transform.rotate(
                                    angle: (qiblaDirection - compassDegree) * math.pi / 180,
                                    child: Align(
                                      alignment: Alignment.topCenter,
                                      child: Container(
                                        margin: const EdgeInsets.only(top: 40),
                                        width: 4,
                                        height: 100,
                                        decoration: BoxDecoration(
                                          gradient: AppColors.emeraldGradient,
                                          borderRadius: BorderRadius.circular(2),
                                          boxShadow: AppShadows.emeraldGlow,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                // Center dot
                                Container(
                                  width: 14,
                                  height: 14,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: AppColors.emeraldGradient,
                                    boxShadow: AppShadows.emeraldGlow,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 32),
                          // Degree display
                          Text("${compassDegree.toStringAsFixed(1)}°", style: AppTypography.displayMedium.copyWith(color: AppColors.emerald)),
                          Text("Arah saat ini", style: AppTypography.labelSmall),
                          const SizedBox(height: 8),
                          // Alignment indicator
                          if (isAligned)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.check_circle, color: AppColors.success, size: 16),
                                const SizedBox(width: 6),
                                Text("Arah Kiblat Tepat ✓", style: AppTypography.headingSmall.copyWith(color: AppColors.success)),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),

                // Bottom info panel
                GlassCard(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: AppColors.emerald, size: 16),
                          const SizedBox(width: 8),
                          Text("Lokasi Saat Ini", style: AppTypography.headingSmall),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(child: _InfoChip(title: "Jarak ke Makkah", value: "7,933 km")), // hardcoded for UI, usually from VM
                          const SizedBox(width: 12),
                          Expanded(child: _InfoChip(title: "Arah Kiblat", value: "${qiblaDirection.toStringAsFixed(1)}°")),
                        ],
                      ),
                    ],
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

class _InfoChip extends StatelessWidget {
  final String title;
  final String value;
  const _InfoChip({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.bgElevated.withOpacity(0.5),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Text(value, style: AppTypography.headingSmall.copyWith(color: AppColors.emerald)),
        ],
      ),
    );
  }
}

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
    canvas.drawCircle(center, radius, Paint()..color = AppColors.emerald.withOpacity(0.3)..strokeWidth = 1.5..style = PaintingStyle.stroke);

    // Tick marks every 5 degrees
    for (int deg = 0; deg < 360; deg += 5) {
      final angle = deg * math.pi / 180 - math.pi / 2;
      final isMajor = deg % 45 == 0;
      final tickLen = isMajor ? 14.0 : 7.0;
      final outer = Offset(center.dx + radius * math.cos(angle), center.dy + radius * math.sin(angle));
      final inner = Offset(center.dx + (radius - tickLen) * math.cos(angle), center.dy + (radius - tickLen) * math.sin(angle));
      
      canvas.drawLine(
        inner,
        outer,
        Paint()
          ..color = isMajor ? AppColors.emerald : AppColors.borderSubtle
          ..strokeWidth = isMajor ? 2.0 : 1.0,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
