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
