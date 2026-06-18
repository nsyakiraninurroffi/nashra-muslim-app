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
