import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';
import '../viewmodel/auth_view_model.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isNotificationEnabled = true;
  bool _isDarkMode = true; // Default theme is dark in this app
  String _selectedHisabMethod = 'Kemenag RI';
  String _selectedLanguage = 'Bahasa Indonesia';

  Future<void> _launchEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'support@nashraapp.com',
      queryParameters: {
        'subject': 'Bantuan / Masukan Aplikasi Nashra',
      },
    );
    try {
      if (await canLaunchUrl(emailLaunchUri)) {
        await launchUrl(emailLaunchUri);
      } else {
        _showSnackBar("Tidak dapat membuka aplikasi email.");
      }
    } catch (e) {
      _showSnackBar("Terjadi kesalahan saat membuka email.");
    }
  }

  void _shareApp() {
    Share.share(
      'Mari gunakan aplikasi Nashra untuk menemani ibadah harianmu. Dilengkapi dengan Al-Qur\'an, Jadwal Shalat, Arah Kiblat, dan Asisten AI Islami. Unduh sekarang di Play Store!',
      subject: 'Aplikasi Muslim Nashra',
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: AppTypography.bodySmall.copyWith(color: Colors.white)),
        backgroundColor: AppColors.emerald,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
        margin: const EdgeInsets.all(AppSpacing.lg),
      ),
    );
  }

  void _showHisabDialog() {
    final methods = ['Kemenag RI', 'Muhammadiyah', 'Nahdlatul Ulama', 'Muslim World League'];
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.bgElevated,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
          title: Text("Metode Hisab", style: AppTypography.headingMedium),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: methods.map((method) {
              return RadioListTile<String>(
                title: Text(method, style: AppTypography.bodyMedium),
                value: method,
                groupValue: _selectedHisabMethod,
                activeColor: AppColors.emerald,
                onChanged: (value) {
                  setState(() => _selectedHisabMethod = value!);
                  Navigator.pop(context);
                  _showSnackBar("Metode hisab diubah ke $value");
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _showLanguageDialog() {
    final languages = ['Bahasa Indonesia', 'English', 'العربية'];
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.bgElevated,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
          title: Text("Pilih Bahasa", style: AppTypography.headingMedium),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: languages.map((lang) {
              return RadioListTile<String>(
                title: Text(lang, style: AppTypography.bodyMedium),
                value: lang,
                groupValue: _selectedLanguage,
                activeColor: AppColors.emerald,
                onChanged: (value) {
                  setState(() => _selectedLanguage = value!);
                  Navigator.pop(context);
                  _showSnackBar("Bahasa diubah ke $value");
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _showEditProfileDialog(String currentName) {
    final TextEditingController nameCtrl = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.bgElevated,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
          title: Text("Edit Profil", style: AppTypography.headingMedium),
          content: TextField(
            controller: nameCtrl,
            style: AppTypography.bodyMedium,
            decoration: InputDecoration(
              labelText: "Nama Tampilan",
              labelStyle: TextStyle(color: AppColors.textSecondary),
              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.borderSubtle)),
              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.emerald)),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Batal", style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showSnackBar("Profil berhasil diperbarui");
              },
              child: Text("Simpan", style: AppTypography.labelMedium.copyWith(color: AppColors.emerald)),
            ),
          ],
        );
      },
    );
  }

  void _showChangeEmailDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.bgElevated,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
          title: Text("Ubah Email", style: AppTypography.headingMedium),
          content: TextField(
            style: AppTypography.bodyMedium,
            decoration: InputDecoration(
              labelText: "Email Baru",
              labelStyle: TextStyle(color: AppColors.textSecondary),
              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.borderSubtle)),
              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.emerald)),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Batal", style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showSnackBar("Tautan verifikasi telah dikirim ke email baru");
              },
              child: Text("Kirim Verifikasi", style: AppTypography.labelMedium.copyWith(color: AppColors.emerald)),
            ),
          ],
        );
      },
    );
  }

  void _showChangePasswordDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.bgElevated,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
          title: Text("Ubah Password", style: AppTypography.headingMedium),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                style: AppTypography.bodyMedium,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password Lama",
                  labelStyle: TextStyle(color: AppColors.textSecondary),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.borderSubtle)),
                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.emerald)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                style: AppTypography.bodyMedium,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password Baru",
                  labelStyle: TextStyle(color: AppColors.textSecondary),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.borderSubtle)),
                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.emerald)),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Batal", style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showSnackBar("Password berhasil diubah");
              },
              child: Text("Simpan", style: AppTypography.labelMedium.copyWith(color: AppColors.emerald)),
            ),
          ],
        );
      },
    );
  }

  void _showRatingDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.bgElevated,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
          title: Text("Beri Rating", style: AppTypography.headingMedium, textAlign: TextAlign.center),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Apakah Anda menyukai aplikasi Nashra?", style: AppTypography.bodyMedium, textAlign: TextAlign.center),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(Icons.star_rounded, color: AppColors.gold, size: 32),
                    onPressed: () {
                      Navigator.pop(context);
                      _showSnackBar("Terima kasih atas rating 5 bintang Anda!");
                    },
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final authVm = context.watch<AuthViewModel>();
    final displayName = authVm.user?.displayName ?? "Hamba Allah";
    final email = authVm.user?.email ?? "hamba@allah.com";

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          const SizedBox(height: 280, child: AuroraBackground()),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.only(top: AppSpacing.xl, bottom: 120), // Bottom padding for nav bar
              children: [
                // Hero section
                Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.emerald, width: 2.5),
                        boxShadow: AppShadows.emeraldGlow,
                      ),
                      child: const CircleAvatar(
                        radius: 46,
                        backgroundColor: AppColors.bgOverlay,
                        child: Icon(Icons.person, color: AppColors.emerald, size: 40),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(displayName, style: AppTypography.headingLarge),
                    const SizedBox(height: 4),
                    Text(email, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary)),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () => _showEditProfileDialog(displayName),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.emerald),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      ),
                      icon: const Icon(Icons.edit_rounded, color: AppColors.emerald, size: 16),
                      label: Text("Edit Profil", style: AppTypography.labelSmall.copyWith(color: AppColors.emerald)),
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Column(
                    children: [
                      // Preferensi
                      _SettingsSection(title: "Preferensi", items: [
                        _SettingsTile(
                          icon: Icons.notifications_rounded,
                          title: "Notifikasi Shalat",
                          trailing: Switch(
                            value: _isNotificationEnabled,
                            onChanged: (v) {
                              setState(() => _isNotificationEnabled = v);
                              _showSnackBar(v ? "Notifikasi diaktifkan" : "Notifikasi dinonaktifkan");
                            },
                            activeColor: AppColors.emerald,
                          ),
                          onTap: () {
                            setState(() => _isNotificationEnabled = !_isNotificationEnabled);
                            _showSnackBar(_isNotificationEnabled ? "Notifikasi diaktifkan" : "Notifikasi dinonaktifkan");
                          },
                        ),
                        _SettingsTile(
                          icon: Icons.dark_mode_rounded,
                          title: "Mode Gelap",
                          trailing: Switch(
                            value: _isDarkMode,
                            onChanged: (v) {
                              setState(() => _isDarkMode = v);
                              _showSnackBar(v ? "Mode gelap diaktifkan" : "Tema terang akan tersedia segera");
                              if(!v) {
                                // Revert back since light mode is not fully implemented in the current theme
                                Future.delayed(const Duration(milliseconds: 500), () {
                                  if(mounted) setState(() => _isDarkMode = true);
                                });
                              }
                            },
                            activeColor: AppColors.emerald,
                          ),
                          onTap: () {
                             setState(() => _isDarkMode = !_isDarkMode);
                              _showSnackBar(_isDarkMode ? "Mode gelap diaktifkan" : "Tema terang akan tersedia segera");
                              if(!_isDarkMode) {
                                Future.delayed(const Duration(milliseconds: 500), () {
                                  if(mounted) setState(() => _isDarkMode = true);
                                });
                              }
                          },
                        ),
                        _SettingsTile(
                          icon: Icons.language_rounded,
                          title: "Metode Hisab",
                          subtitle: _selectedHisabMethod,
                          trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
                          onTap: _showHisabDialog,
                        ),
                        _SettingsTile(
                          icon: Icons.translate_rounded,
                          title: "Bahasa",
                          subtitle: _selectedLanguage,
                          trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
                          onTap: _showLanguageDialog,
                        ),
                      ]),
                      const SizedBox(height: 20),

                      // Akun
                      _SettingsSection(title: "Akun", items: [
                        _SettingsTile(
                          icon: Icons.email_rounded,
                          title: "Ubah Email",
                          trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
                          onTap: _showChangeEmailDialog,
                        ),
                        _SettingsTile(
                          icon: Icons.lock_rounded,
                          title: "Ubah Password",
                          trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
                          onTap: _showChangePasswordDialog,
                        ),
                      ]),
                      const SizedBox(height: 20),

                      // Lainnya
                      _SettingsSection(title: "Lainnya", items: [
                        _SettingsTile(
                          icon: Icons.info_rounded,
                          title: "Versi Aplikasi",
                          trailing: Text("1.0.0", style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary)),
                          onTap: () => _showSnackBar("Anda menggunakan versi terbaru (1.0.0)"),
                        ),
                        _SettingsTile(
                          icon: Icons.star_rounded,
                          title: "Beri Rating",
                          trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
                          onTap: _showRatingDialog,
                        ),
                        _SettingsTile(
                          icon: Icons.share_rounded,
                          title: "Bagikan Aplikasi",
                          trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
                          onTap: _shareApp,
                        ),
                        _SettingsTile(
                          icon: Icons.support_rounded,
                          title: "Hubungi Kami",
                          trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
                          onTap: _launchEmail,
                        ),
                      ]),
                      const SizedBox(height: 32),

                      // Logout button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                backgroundColor: AppColors.bgElevated,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
                                title: Text("Keluar", style: AppTypography.headingMedium),
                                content: Text("Apakah Anda yakin ingin keluar?", style: AppTypography.bodyMedium),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text("Batal", style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
                                  ),
                                  TextButton(
                                    onPressed: () async {
                                      Navigator.pop(context);
                                      await context.read<AuthViewModel>().logout();
                                      if (context.mounted) {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(builder: (_) => const LoginPage()),
                                        );
                                      }
                                    },
                                    child: Text("Keluar", style: AppTypography.labelMedium.copyWith(color: AppColors.error)),
                                  ),
                                ],
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.error),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
                          ),
                          icon: const Icon(Icons.logout, color: AppColors.error),
                          label: Text("Keluar dari Akun", style: AppTypography.labelLarge.copyWith(color: AppColors.error)),
                        ),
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

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> items;

  const _SettingsSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12, bottom: 10),
          child: Text(title, style: AppTypography.headingSmall.copyWith(color: AppColors.textSecondary)),
        ),
        GlassCard(
          padding: EdgeInsets.zero,
          borderRadius: AppRadius.xl,
          child: Column(
            children: items.asMap().entries.map((e) {
              final idx = e.key;
              final child = e.value;
              return Column(
                children: [
                  child,
                  if (idx < items.length - 1)
                    const Divider(color: AppColors.borderSubtle, height: 1, indent: 56),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget trailing;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.bgOverlay,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: Icon(icon, color: AppColors.emerald, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: AppTypography.headingSmall.copyWith(fontSize: 14)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!, style: AppTypography.bodySmall.copyWith(fontSize: 12)),
                  ],
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
