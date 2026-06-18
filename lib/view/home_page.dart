import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../constants/app_animations.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';
import '../components/animated_list_item.dart';
import '../components/prayer_time_card.dart';
import '../viewmodel/auth_view_model.dart';
import '../viewmodel/shalat_view_model.dart';
import '../viewmodel/quran_view_model.dart';
import 'quran_page.dart';
import 'shalat_page.dart';
import 'qibla_page.dart';
import 'doa_page.dart';
import 'asmaul_husna_page.dart';
import '../screens/chat_screen.dart';
import 'ramadhan_page.dart';
import 'package:share_plus/share_plus.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  Timer? _clockTimer;
  String _currentTime = '';
  String _currentDate = '';
  String _hijriDate = '';
  String _locationName = 'Memuat lokasi...';
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _updateClock();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) => _updateClock());
    _getUserLocation();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ShalatViewModel>().getJadwalShalat();
      context.read<QuranViewModel>().ambilAyatHariIni();
    });
  }

  void _updateClock() {
    final now = DateTime.now();
    final hijri = HijriCalendar.fromDate(now);
    
    setState(() {
      _currentTime = DateFormat('HH:mm:ss').format(now);
      _currentDate = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(now);
      _hijriDate = '${hijri.hDay} ${_getHijriMonthName(hijri.hMonth)} ${hijri.hYear} H';
    });
  }

  String _getHijriMonthName(int month) {
    const months = [
      'Muharram', 'Safar', 'Rabiul Awal', 'Rabiul Akhir',
      'Jumadil Awal', 'Jumadil Akhir', 'Rajab', 'Syaban',
      'Ramadhan', 'Syawal', 'Dzulqaidah', 'Dzulhijjah',
    ];
    if (month >= 1 && month <= 12) return months[month - 1];
    return '';
  }

  Future<void> _getUserLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _locationName = 'Lokasi tidak aktif');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _locationName = 'Izin lokasi ditolak');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() => _locationName = 'Izin lokasi ditolak permanen');
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
      );
      
      // Use reverse geocoding approximation from coordinates
      setState(() {
        _locationName = '${position.latitude.toStringAsFixed(2)}°, ${position.longitude.toStringAsFixed(2)}°';
      });
      
      // Try to get a more meaningful location name via placemark
      _resolveLocationName(position);
    } catch (e) {
      setState(() => _locationName = 'Indonesia');
    }
  }

  Future<void> _resolveLocationName(Position position) async {
    // Since we don't have geocoding package, show coordinates nicely
    // The shalat_view_model already handles location for prayer times
    // We keep the coordinate display which is accurate
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authVm = context.watch<AuthViewModel>();
    final shalatVm = context.watch<ShalatViewModel>();
    final quranVm = context.watch<QuranViewModel>();

    final userName = authVm.user?.displayName?.isNotEmpty == true 
        ? authVm.user!.displayName! 
        : (authVm.user?.email != null ? authVm.user!.email!.split('@').first : 'Hamba Allah');
    final nextPrayerName = shalatVm.nextPrayer.isEmpty ? 'Subuh' : shalatVm.nextPrayer;
    final countdown = shalatVm.countdownFormatted;
    final nextTime = shalatVm.nextPrayerTime.isEmpty ? '--:--' : shalatVm.nextPrayerTime;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          // ── HERO SLIVER (collapsible)
          SliverAppBar(
            expandedHeight: 280,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              background: Stack(
                children: [
                  const AuroraBackground(),
                  Positioned(
                    bottom: 24,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Greeting
                        Text(
                          "Assalaamu'alaikum,",
                          style: AppTypography.labelMedium.copyWith(
                            color: AppColors.emeraldSoft,
                            fontSize: 13,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(userName, style: AppTypography.displayMedium.copyWith(color: Colors.white)),
                        const SizedBox(height: 8),
                        // Location row
                        Row(
                          children: [
                            Icon(Icons.location_on_outlined, color: AppColors.emerald.withOpacity(0.7), size: 14),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                _locationName,
                                style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary, fontSize: 11),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        // Next prayer card
                        GlassCard(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          child: Row(
                            children: [
                              _buildPulsingDot(),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      nextPrayerName,
                                      style: AppTypography.headingSmall.copyWith(color: AppColors.textPrimary),
                                    ),
                                    Text(
                                      '- $countdown',
                                      style: AppTypography.labelMedium.copyWith(color: AppColors.emeraldSoft),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    nextTime,
                                    style: AppTypography.displayMedium.copyWith(color: AppColors.emerald, fontSize: 24),
                                  ),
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
            ),
          ),

          // ── CONTENT
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 20),

                // Realtime clock & date
                GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      // Clock
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.schedule_rounded, color: AppColors.emerald, size: 16),
                              const SizedBox(width: 6),
                              Text(
                                _currentTime,
                                style: AppTypography.headingLarge.copyWith(
                                  color: AppColors.emerald,
                                  fontFeatures: [const FontFeature.tabularFigures()],
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _currentDate,
                            style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Hijri date
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Icon(
                            Icons.calendar_month_rounded,
                            color: AppColors.gold,
                            size: 18,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _hijriDate,
                            style: AppTypography.labelMedium.copyWith(
                              color: AppColors.gold,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Prayer times horizontal scroll
                _SectionHeader(title: "Jadwal Shalat Hari Ini", onSeeAll: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ShalatPage()));
                }),
                const SizedBox(height: 12),
                SizedBox(
                  height: 90,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (_, i) {
                      final prayers = [
                        {'name': 'Subuh', 'time': shalatVm.todaySchedule?.subuh ?? '--:--'},
                        {'name': 'Dzuhur', 'time': shalatVm.todaySchedule?.dzuhur ?? '--:--'},
                        {'name': 'Ashar', 'time': shalatVm.todaySchedule?.ashar ?? '--:--'},
                        {'name': 'Maghrib', 'time': shalatVm.todaySchedule?.maghrib ?? '--:--'},
                        {'name': 'Isya', 'time': shalatVm.todaySchedule?.isya ?? '--:--'},
                      ];
                      final isNext = prayers[i]['name'] == shalatVm.nextPrayer;
                      final isPast = _isPrayerPast(prayers[i]['time']!, shalatVm.nextPrayer, prayers[i]['name']!);
                      
                      return AnimatedListItem(
                        index: i,
                        child: _PrayerChip(
                          name: prayers[i]['name']!,
                          time: prayers[i]['time']!,
                          isNext: isNext,
                          isPast: isPast,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 28),

                // Ayat of the day
                _SectionHeader(
                  title: "Ayat Hari Ini",
                  onSeeAll: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const QuranPage()));
                  },
                ),
                const SizedBox(height: 12),
                AnimatedListItem(
                  index: 0,
                  child: GlassCard(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          quranVm.ayatArab.isNotEmpty ? quranVm.ayatArab : 'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ',
                          style: AppTypography.arabicLarge.copyWith(color: AppColors.gold),
                          textAlign: TextAlign.right,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          quranVm.ayatLatin.isNotEmpty ? quranVm.ayatLatin : 'Bismillaahir-rahmaanir-rahiim',
                          style: AppTypography.bodySmall.copyWith(fontStyle: FontStyle.italic, color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          quranVm.ayatIndo.isNotEmpty ? quranVm.ayatIndo : 'Dengan nama Allah Yang Maha Pengasih, Maha Penyayang.',
                          style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.share_outlined, color: AppColors.emerald, size: 20),
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                Share.share(
                                  '"${quranVm.ayatIndo}"\n\n(Nashra - Ayat Harian)',
                                  subject: 'Ayat Harian dari Nashra',
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.bookmark_border, color: AppColors.emerald, size: 20),
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Ayat berhasil disimpan ke Koleksi Anda", style: AppTypography.bodySmall.copyWith(color: Colors.white)),
                                    backgroundColor: AppColors.emerald,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),

                // Feature grid 2x3
                _SectionHeader(title: "Fitur Utama"),
                const SizedBox(height: 12),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                  padding: EdgeInsets.zero,
                  children: [
                    AnimatedListItem(index: 0, child: _FeatureCard(icon: Icons.menu_book_rounded, label: "Al-Qur'an", color: AppColors.emerald, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuranPage())))),
                    AnimatedListItem(index: 1, child: _FeatureCard(icon: Icons.access_time_rounded, label: "Shalat", color: AppColors.emerald, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ShalatPage())))),
                    AnimatedListItem(index: 2, child: _FeatureCard(icon: Icons.explore_rounded, label: "Kiblat", color: AppColors.aurora3, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QiblaPage())))),
                    AnimatedListItem(index: 3, child: _FeatureCard(icon: Icons.volunteer_activism_rounded, label: "Doa", color: AppColors.gold, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DoaPage())))),
                    AnimatedListItem(index: 4, child: _FeatureCard(icon: Icons.star_rounded, label: "Asmaul Husna", color: AppColors.gold, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AsmaulHusnaPage())))),
                    AnimatedListItem(index: 5, child: _FeatureCard(icon: Icons.smart_toy_rounded, label: "AI Chat", color: AppColors.emerald, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen())))),
                  ],
                ),
                const SizedBox(height: 28),

                // Ramadhan banner
                AnimatedListItem(
                  index: 0,
                  child: GlassCard(
                    gradient: AppColors.heroGradient,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const RamadhanPage()));
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.nightlight_round, color: AppColors.gold, size: 28),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Ramadhan", style: AppTypography.headingSmall.copyWith(color: Colors.white)),
                              Text("Persiapkan dirimu untuk bulan suci", style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary)),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: AppColors.emerald),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 120), // nav bar clearance
              ]),
            ),
          ),
        ],
      ),
    );
  }

  bool _isPrayerPast(String prayerTime, String nextPrayer, String prayerName) {
    // A prayer is past if it comes before the current prayer
    final order = ['Subuh', 'Dzuhur', 'Ashar', 'Maghrib', 'Isya'];
    final nextIdx = order.indexOf(nextPrayer);
    final thisIdx = order.indexOf(prayerName);
    if (nextIdx == -1 || thisIdx == -1) return false;
    return thisIdx < nextIdx;
  }

  Widget _buildPulsingDot() {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.emerald.withOpacity(_pulseAnimation.value),
            boxShadow: [
              BoxShadow(
                color: AppColors.emerald.withOpacity(_pulseAnimation.value * 0.5),
                blurRadius: 8 * _pulseAnimation.value,
                spreadRadius: 2 * _pulseAnimation.value,
              )
            ],
          ),
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const _SectionHeader({required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTypography.headingMedium),
        if (onSeeAll != null)
          GestureDetector(
            onTap: onSeeAll,
            child: Text('Lihat Semua', style: AppTypography.labelMedium.copyWith(color: AppColors.emerald)),
          ),
      ],
    );
  }
}

class _PrayerChip extends StatelessWidget {
  final String name;
  final String time;
  final bool isNext;
  final bool isPast;

  const _PrayerChip({required this.name, required this.time, required this.isNext, required this.isPast});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      width: 90,
      decoration: BoxDecoration(
        color: isNext ? AppColors.emerald.withOpacity(0.15) : AppColors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: isNext ? AppColors.emerald.withOpacity(0.5) : AppColors.borderSubtle),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            name,
            style: AppTypography.labelMedium.copyWith(
              color: isNext ? AppColors.emerald : (isPast ? AppColors.textTertiary : AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            time,
            style: AppTypography.headingMedium.copyWith(
              color: isNext ? AppColors.emerald : (isPast ? AppColors.textTertiary : AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _FeatureCard({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.zero,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              gradient: color == AppColors.gold ? AppColors.goldGradient : AppColors.emeraldGradient,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 10),
          Text(label, style: AppTypography.labelSmall.copyWith(color: AppColors.textPrimary), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}