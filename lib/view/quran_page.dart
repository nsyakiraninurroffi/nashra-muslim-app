import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';
import '../components/animated_list_item.dart';
import '../viewmodel/quran_view_model.dart';
import 'quran_detail_page.dart';
import 'quran_juz_detail_page.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuranViewModel>().fetchSurat();
    });
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<QuranViewModel>();
    
    final filteredSurat = vm.listSurat.where((s) {
      return s.namaLatin.toLowerCase().contains(_query.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 160,
              backgroundColor: AppColors.bg,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  children: [
                    const SizedBox(height: 160, child: AuroraBackground()),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.xl, AppSpacing.lg, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Al-Qur'an Al-Karim",
                              style: AppTypography.displayMedium.copyWith(color: Colors.white, fontSize: 32),
                            ),
                            Text(
                              "114 Surah",
                              style: AppTypography.labelMedium.copyWith(color: AppColors.emeraldSoft),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.md),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  borderRadius: AppRadius.pill,
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() => _query = v),
                    style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary),
                    decoration: InputDecoration(
                      hintText: 'Cari surah...',
                      prefixIcon: const Icon(Icons.search, color: AppColors.textTertiary),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _SliverAppBarDelegate(
                TabBar(
                  controller: _tabCtrl,
                  tabs: const [Tab(text: 'Surah'), Tab(text: 'Juz')],
                ),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabCtrl,
          children: [
            // SURAH LIST
            vm.isLoading
                ? const Center(child: CircularProgressIndicator(color: AppColors.emerald))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
                    itemCount: filteredSurat.length,
                    itemBuilder: (context, index) {
                      final s = filteredSurat[index];
                      return AnimatedListItem(
                        index: index,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => QuranDetailPage(nomor: s.nomor, nama: s.namaLatin)),
                            );
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                              color: AppColors.bgSurface,
                              border: Border(bottom: BorderSide(color: AppColors.borderSubtle, width: 0.5)),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                            child: Row(
                              children: [
                                Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    color: AppColors.emerald.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(AppRadius.md),
                                  ),
                                  child: Center(
                                    child: Text('${s.nomor}', style: AppTypography.labelLarge.copyWith(color: AppColors.emerald)),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(s.namaLatin, style: AppTypography.headingSmall),
                                      const SizedBox(height: 2),
                                      Text('${s.jumlahAyat} Ayat', style: AppTypography.bodySmall),
                                    ],
                                  ),
                                ),
                                Text(s.nama, style: AppTypography.arabicSmall.copyWith(color: AppColors.gold, fontSize: 22)),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  
            // JUZ LIST
            ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
              itemCount: 30,
              itemBuilder: (context, index) {
                final juz = index + 1;
                return AnimatedListItem(
                  index: index,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => QuranJuzDetailPage(juzNumber: juz)),
                      );
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        color: AppColors.bgSurface,
                        border: Border(bottom: BorderSide(color: AppColors.borderSubtle, width: 0.5)),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                      child: Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: AppColors.emerald.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(AppRadius.md),
                            ),
                            child: Center(
                              child: Text('$juz', style: AppTypography.labelLarge.copyWith(color: AppColors.emerald)),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Juz $juz', style: AppTypography.headingSmall),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: AppColors.emerald),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;
  _SliverAppBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: AppColors.bg,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}