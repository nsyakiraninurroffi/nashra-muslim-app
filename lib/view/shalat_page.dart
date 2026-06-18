import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/animated_list_item.dart';
import '../components/prayer_time_card.dart';
import '../viewmodel/shalat_view_model.dart';
import 'prayer_detail_page.dart';

class ShalatPage extends StatefulWidget {
  const ShalatPage({super.key});

  @override
  State<ShalatPage> createState() => _ShalatPageState();
}

class _ShalatPageState extends State<ShalatPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ShalatViewModel>().getJadwalShalat();
    });
  }

  IconData _getIconForPrayer(String name) {
    switch (name.toLowerCase()) {
      case 'imsak': return Icons.nights_stay_outlined;
      case 'subuh': return Icons.wb_twilight;
      case 'terbit': return Icons.brightness_5_outlined;
      case 'dhuha': return Icons.wb_sunny_outlined;
      case 'dzuhur': return Icons.wb_sunny;
      case 'ashar': return Icons.brightness_low;
      case 'maghrib': return Icons.brightness_4_outlined;
      case 'isya': return Icons.nights_stay;
      default: return Icons.access_time;
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ShalatViewModel>();
    
    final nextPrayerName = vm.nextPrayer.isEmpty ? 'Subuh' : vm.nextPrayer;
    final nextPrayerTime = vm.nextPrayerTime.isEmpty ? '--:--' : vm.nextPrayerTime;
    final remaining = vm.countdownFormatted;
    // Calculate naive progress based on countdown assuming max 12 hours between prayers
    final progress = vm.countdown.inMinutes > 0 ? (1.0 - (vm.countdown.inMinutes / (12 * 60))).clamp(0.0, 1.0) : 0.0;
    
    final cityName = 'Jakarta, ID'; // Use geolocator in real logic
    final hijriDate = '14 Ramadhan 1446 H'; // Placeholder

    final schedule = vm.todaySchedule;
    final prayers = schedule != null ? [
      {'name': 'Imsak', 'time': schedule.imsak},
      {'name': 'Subuh', 'time': schedule.subuh},
      {'name': 'Terbit', 'time': schedule.terbit},
      {'name': 'Dhuha', 'time': schedule.dhuha},
      {'name': 'Dzuhur', 'time': schedule.dzuhur},
      {'name': 'Ashar', 'time': schedule.ashar},
      {'name': 'Maghrib', 'time': schedule.maghrib},
      {'name': 'Isya', 'time': schedule.isya},
    ] : [];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          const AuroraBackground(),
          CustomScrollView(
            slivers: [
              // Hero — next prayer countdown
              SliverToBoxAdapter(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: const DecoratedBox(
                        decoration: BoxDecoration(gradient: AppColors.heroGradient),
                      ),
                    ),
                    SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.xl),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("SHALAT SELANJUTNYA", style: AppTypography.labelSmall.copyWith(color: AppColors.emerald)),
                            const SizedBox(height: 4),
                            Text(nextPrayerName, style: AppTypography.displayLarge.copyWith(color: Colors.white, letterSpacing: 3)),
                            Text(nextPrayerTime, style: AppTypography.display.copyWith(color: AppColors.emerald)),
                            const SizedBox(height: AppSpacing.md),
                            // Progress bar
                            ClipRRect(
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                              child: LinearProgressIndicator(
                                value: progress,
                                backgroundColor: AppColors.emerald.withOpacity(0.15),
                                color: AppColors.emerald,
                                minHeight: 4,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text("Tersisa $remaining", style: AppTypography.bodyMedium),
                            const SizedBox(height: AppSpacing.xl),
                            // Location row
                            Row(
                              children: [
                                const Icon(Icons.location_on, color: AppColors.emerald, size: 14),
                                const SizedBox(width: 4),
                                Text(cityName, style: AppTypography.labelSmall.copyWith(color: AppColors.emerald)),
                                const Spacer(),
                                Text(hijriDate, style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Prayer list
              if (vm.isLoading)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator(color: AppColors.emerald)),
                )
              else if (prayers.isNotEmpty)
                SliverPadding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (_, i) {
                        final prayer = prayers[i];
                        final name = prayer['name'] as String;
                        final time = prayer['time'] as String;
                        
                        // Naive status logic based on view model's nextPrayer
                        PrayerStatus status = PrayerStatus.upcoming;
                        if (name == vm.nextPrayer) {
                          status = PrayerStatus.next;
                        } else if (name == vm.currentPrayer) {
                          status = PrayerStatus.past; // Usually current prayer has started, so it's past
                        }

                        return AnimatedListItem(
                          index: i,
                          child: PrayerTimeCard(
                            name: name,
                            time: time,
                            icon: _getIconForPrayer(name),
                            status: status,
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (_) => const PrayerDetailPage()));
                            },
                          ),
                        );
                      },
                      childCount: prayers.length,
                    ),
                  ),
                )
              else
                SliverFillRemaining(
                  child: Center(
                    child: Text('Gagal memuat jadwal shalat.', style: AppTypography.bodyMedium),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}