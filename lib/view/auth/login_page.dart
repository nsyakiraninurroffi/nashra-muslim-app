import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../constants/app_theme.dart';
import '../../components/primary_button.dart';
import '../../components/islamic_pattern_background.dart';
import '../../viewmodel/auth_view_model.dart';
import 'register_page.dart';
import '../../main.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure = true;

  String? _localError;

  bool _validate() {
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text.trim();

    if (email.isEmpty) {
      setState(() => _localError = 'Email tidak boleh kosong.');
      return false;
    }
    final emailRegex = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    if (!emailRegex.hasMatch(email)) {
      setState(() => _localError = 'Format email tidak valid.');
      return false;
    }
    if (password.isEmpty) {
      setState(() => _localError = 'Password tidak boleh kosong.');
      return false;
    }
    if (password.length < 6) {
      setState(() => _localError = 'Password minimal 6 karakter.');
      return false;
    }
    setState(() => _localError = null);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final authVm = context.watch<AuthViewModel>();
    final displayError = _localError ?? authVm.error;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Container(
          height: screenHeight,
          decoration: const BoxDecoration(
            gradient: AppColors.backgroundGradient,
          ),
          child: Column(
            children: [
              // Top Section (30%)
              SizedBox(
                height: screenHeight * 0.35,
                child: Stack(
                  children: [
                    Container(
                      color: AppColors.goldMuted.withOpacity(0.05),
                      child: const IslamicPatternBackground(),
                    ),
                    SafeArea(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.star_border, color: AppColors.gold, size: 64),
                            const SizedBox(height: AppSpacing.spaceMD),
                            Text(
                              "Selamat Datang",
                              style: AppTypography.displayLarge,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Form Section (70%)
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.spaceLG),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(AppRadius.radiusLG),
                      topRight: Radius.circular(AppRadius.radiusLG),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (displayError != null) ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: AppSpacing.spaceMD),
                          decoration: BoxDecoration(
                            color: AppColors.error.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppRadius.radiusSM),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.error_outline_rounded, color: AppColors.error, size: 16),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  displayError,
                                  style: AppTypography.bodyMedium.copyWith(color: AppColors.error),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      TextField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary),
                        onChanged: (_) {
                          if (_localError != null) setState(() => _localError = null);
                        },
                        decoration: InputDecoration(
                          labelText: 'Alamat Email',
                          prefixIcon: const Icon(Icons.email_outlined, color: AppColors.gold),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.spaceMD),
                      TextField(
                        controller: _passwordCtrl,
                        obscureText: _obscure,
                        style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary),
                        onChanged: (_) {
                          if (_localError != null) setState(() => _localError = null);
                        },
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.gold),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                              color: AppColors.gold,
                            ),
                            onPressed: () => setState(() => _obscure = !_obscure),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.spaceLG),
                      PrimaryButton(
                        label: 'Masuk',
                        isLoading: authVm.isLoading,
                        onPressed: () async {
                          if (!_validate()) return;
                          final ok = await context
                              .read<AuthViewModel>()
                              .login(_emailCtrl.text.trim(), _passwordCtrl.text.trim());
                          if (ok && mounted) {
                            Navigator.pushReplacement(
                                context, MaterialPageRoute(builder: (_) => const MainPage()));
                          }
                        },
                      ),
                      const SizedBox(height: AppSpacing.spaceMD),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                              context, MaterialPageRoute(builder: (_) => const RegisterPage()));
                        },
                        child: Text(
                          'Belum punya akun? Daftar',
                          style: AppTypography.bodyMedium.copyWith(color: AppColors.gold),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.spaceLG),
                      OutlinedButton.icon(
                        onPressed: () {
                          // Placeholder for google sign-in if not implemented yet
                        },
                        icon: const Icon(Icons.g_mobiledata, color: AppColors.textPrimary, size: 28),
                        label: Text(
                          'Masuk dengan Google',
                          style: AppTypography.headingMedium.copyWith(color: AppColors.textPrimary, fontSize: 16),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.textPrimary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppRadius.radiusFull),
                          ),
                          minimumSize: const Size(double.infinity, 52),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
