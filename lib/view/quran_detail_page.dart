import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../repository/quran_repository.dart';
import '../viewmodel/user_view_model.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/glass_card.dart';
import '../components/animated_list_item.dart';
import 'package:share_plus/share_plus.dart';

class QuranDetailPage extends StatefulWidget {
  final int nomor;
  final String nama;
  
  const QuranDetailPage({super.key, required this.nomor, required this.nama});

  @override
  State<QuranDetailPage> createState() => _QuranDetailPageState();
}

class _QuranDetailPageState extends State<QuranDetailPage> {
  Map<String, dynamic>? _surahData;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadSurah();
  }

  Future<void> _loadSurah() async {
    try {
      final data = await QuranRepository().fetchDetailSurat(widget.nomor);
      if (mounted) {
        setState(() {
          _surahData = data;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final userVm = context.watch<UserViewModel>();
    final int ayatCount = _surahData != null && _surahData!['jumlahAyat'] != null ? _surahData!['jumlahAyat'] : 0;
    final String tempatTurun = _surahData != null ? (_surahData!['tempatTurun'] ?? 'Makkiyah') : 'Makkiyah';

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.nama, style: AppTypography.headingMedium),
            if (!_isLoading && !_hasError)
              Text('$ayatCount Ayat • $tempatTurun', style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.bookmark_border, color: AppColors.textPrimary), onPressed: () {}),
          IconButton(icon: const Icon(Icons.format_size, color: AppColors.textPrimary), onPressed: () {}),
          IconButton(icon: const Icon(Icons.volume_up_outlined, color: AppColors.textPrimary), onPressed: () {}),
        ],
      ),
      body: _buildBody(userVm),
    );
  }

  Widget _buildBody(UserViewModel userVm) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.emerald));
    }
    if (_hasError || _surahData == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, color: AppColors.error, size: 48),
            const SizedBox(height: AppSpacing.md),
            Text('Gagal memuat ayat', style: AppTypography.headingMedium),
            TextButton(
              onPressed: () {
                setState(() {
                  _isLoading = true;
                  _hasError = false;
                });
                _loadSurah();
              },
              child: const Text('Coba Lagi', style: TextStyle(color: AppColors.emerald)),
            ),
          ],
        ),
      );
    }

    final data = _surahData!;
    final List ayat = data['ayat'] ?? [];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
      itemCount: ayat.length + 1, // +1 for Basmalah
      itemBuilder: (ctx, i) {
        if (i == 0) {
          // Basmalah hero card
          return AnimatedListItem(
            index: 0,
            child: GlassCard(
              gradient: AppColors.heroGradient,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
              borderRadius: AppRadius.lg,
              child: const Center(
                child: Text(
                  'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ',
                  style: TextStyle(fontFamily: 'Scheherazade New', fontSize: 32, color: AppColors.gold, height: 1.5),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }

        final a = ayat[i - 1];
        final int nomorAyat = a['nomorAyat'] ?? i;
        final String arab = a['teksArab'] ?? '';
        final String latin = a['teksLatin'] ?? '';
        final String indo = a['teksIndonesia'] ?? '';
        final bool bookmarked = userVm.isAyatBookmarked(widget.nomor, nomorAyat);

        return AnimatedListItem(
          index: i,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.lg),
              // Ayat number badge row
              Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppColors.emeraldGradient,
                    ),
                    child: Center(
                      child: Text('$nomorAyat', style: AppTypography.labelSmall.copyWith(color: Colors.white)),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(bookmarked ? Icons.bookmark : Icons.bookmark_border, color: AppColors.emerald, size: 20),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => userVm.toggleAyatBookmark(widget.nomor, nomorAyat),
                  ),
                  IconButton(
                    icon: const Icon(Icons.share_outlined, color: AppColors.emerald, size: 20),
                    visualDensity: VisualDensity.compact,
                    onPressed: () {
                      Share.share(
                        '"$indo"\n\n(QS. ${widget.nama}: $nomorAyat) - Dibagikan via Nashra',
                        subject: 'Ayat Suci Al-Qur\'an',
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.play_circle_outline, color: AppColors.emerald, size: 20),
                    visualDensity: VisualDensity.compact,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
                              const SizedBox(width: 12),
                              Text("Memutar audio QS. ${widget.nama}: $nomorAyat...", style: AppTypography.bodySmall.copyWith(color: Colors.white)),
                            ],
                          ),
                          backgroundColor: AppColors.emerald,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              // Arabic text
              Align(
                alignment: Alignment.centerRight,
                child: Text(arab, style: AppTypography.arabicLarge.copyWith(color: AppColors.gold), textAlign: TextAlign.right),
              ),
              const SizedBox(height: AppSpacing.md),
              // Latin
              if (latin.isNotEmpty)
                Text(latin, style: AppTypography.bodySmall.copyWith(fontStyle: FontStyle.italic, color: AppColors.textSecondary)),
              const SizedBox(height: AppSpacing.sm),
              // Translation
              Text(indo, style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary)),
              const SizedBox(height: AppSpacing.md),
              const Divider(color: AppColors.borderSubtle, height: 32),
            ],
          ),
        );
      },
    );
  }
}