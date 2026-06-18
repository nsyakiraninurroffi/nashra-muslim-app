import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';

class QuranJuzDetailPage extends StatefulWidget {
  final int juzNumber;
  const QuranJuzDetailPage({super.key, required this.juzNumber});

  @override
  State<QuranJuzDetailPage> createState() => _QuranJuzDetailPageState();
}

class _QuranJuzDetailPageState extends State<QuranJuzDetailPage> {
  bool _isLoading = true;
  String? _error;
  Map<String, dynamic>? _juzData;

  @override
  void initState() {
    super.initState();
    _fetchJuzData();
  }

  Future<void> _fetchJuzData() async {
    try {
      final response = await http.get(Uri.parse('https://api.quran.gading.dev/juz/${widget.juzNumber}'));
      if (response.statusCode == 200) {
        setState(() {
          _juzData = json.decode(response.body)['data'];
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = 'Gagal memuat data Juz';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Koneksi error: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text('Juz ${widget.juzNumber}', style: AppTypography.headingMedium),
        elevation: 0,
      ),
      body: Stack(
        children: [
          const AuroraBackground(),
          if (_isLoading)
            const Center(child: CircularProgressIndicator(color: AppColors.emerald))
          else if (_error != null)
            Center(child: Text(_error!, style: AppTypography.bodyMedium.copyWith(color: Colors.red)))
          else
            _buildJuzContent(),
        ],
      ),
    );
  }

  Widget _buildJuzContent() {
    if (_juzData == null) return const SizedBox();
    
    final verses = _juzData!['verses'] as List;
    final startInfo = _juzData!['juzStartInfo'];
    final endInfo = _juzData!['juzEndInfo'];

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            gradient: AppColors.heroGradient,
            border: Border(bottom: BorderSide(color: AppColors.borderSubtle.withOpacity(0.5))),
          ),
          child: Column(
            children: [
              Text("Juz ${widget.juzNumber}", style: AppTypography.headingLarge.copyWith(color: Colors.white)),
              const SizedBox(height: 4),
              Text("$startInfo - $endInfo", style: AppTypography.bodySmall.copyWith(color: AppColors.emeraldSoft)),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.lg),
            itemCount: verses.length,
            separatorBuilder: (context, index) => const Divider(color: AppColors.borderSubtle, height: 32),
            itemBuilder: (context, index) {
              final verse = verses[index];
              final numberInSurah = verse['number']?['inSurah'] ?? (index + 1);
              final text = verse['text']?['arab'] ?? '';
              
              String transliteration = '';
              if (verse['text'] != null && verse['text']['transliteration'] is Map) {
                transliteration = verse['text']['transliteration']['en']?.toString() ?? '';
              } else if (verse['text'] != null && verse['text']['transliteration'] != null) {
                transliteration = verse['text']['transliteration'].toString();
              }
              
              String translation = '';
              if (verse['translation'] is Map) {
                translation = verse['translation']['id']?.toString() ?? '';
              } else if (verse['translation'] != null) {
                translation = verse['translation'].toString();
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.emerald.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          border: Border.all(color: AppColors.emerald.withOpacity(0.3)),
                        ),
                        child: Text(
                          '$numberInSurah',
                          style: AppTypography.labelMedium.copyWith(color: AppColors.emerald),
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.share_outlined, color: AppColors.emerald, size: 20),
                            onPressed: () {
                              Share.share(
                                '"$translation"\n\n(Q.S. Ayat $numberInSurah - Juz ${widget.juzNumber})',
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.play_arrow_rounded, color: AppColors.emerald),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Memutar audio ayat $numberInSurah...'),
                                  backgroundColor: AppColors.emerald,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    text,
                    style: AppTypography.arabicLarge,
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    transliteration,
                    style: AppTypography.bodySmall.copyWith(fontStyle: FontStyle.italic, color: AppColors.emerald),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    translation,
                    style: AppTypography.bodyMedium,
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
