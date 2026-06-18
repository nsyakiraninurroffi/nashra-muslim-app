import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../viewmodel/auth_view_model.dart';
import 'get_started_page.dart';
import '../main.dart'; // For MainPage

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    
    _ctrl.forward();

    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        final authVm = context.read<AuthViewModel>();
        if (authVm.user != null) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainPage()));
        } else {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const GetStartedPage()));
        }
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          const AuroraBackground(),
          FadeTransition(
            opacity: _fade,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppColors.emeraldGradient,
                      boxShadow: AppShadows.emeraldGlow,
                    ),
                    child: const Icon(Icons.nightlight_round, color: Colors.white, size: 40),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'نور',
                    style: AppTypography.arabicDisplay.copyWith(color: AppColors.gold, fontSize: 48),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Muslim App',
                    style: AppTypography.headingLarge.copyWith(color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 48,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _fade,
              child: Center(
                child: SizedBox(
                  width: 100,
                  height: 4,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: const Duration(seconds: 2),
                      builder: (context, value, _) => LinearProgressIndicator(
                        value: value,
                        backgroundColor: AppColors.emerald.withOpacity(0.15),
                        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.emerald),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}