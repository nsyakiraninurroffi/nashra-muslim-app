import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';
import '../components/animated_list_item.dart';
import '../viewmodel/doa_view_model.dart';
import '../model/doa_model.dart';
import 'doa_detail_page.dart';

class DoaPage extends StatefulWidget {
  const DoaPage({super.key});

  @override
  State<DoaPage> createState() => _DoaPageState();
}

class _DoaPageState extends State<DoaPage> {
  String _searchQuery = '';
  String _selectedCategory = 'Semua';
  final List<String> _categories = [
    'Semua', 'Harian', 'Pagi & Petang', 'Makan', 'Tidur', 'Perjalanan', 'Lainnya'
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DoaViewModel>().ambilDoa();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<DoaViewModel>();

    List<DoaModel> filteredList = vm.listDoa.where((doa) {
      final matchQuery = doa.doa.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchCategory = _selectedCategory == 'Semua' || 
          doa.doa.toLowerCase().contains(_selectedCategory.toLowerCase()) ||
          (_selectedCategory == 'Harian' && !doa.doa.toLowerCase().contains('sholat'));
          
      return matchQuery && matchCategory;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 140,
              backgroundColor: AppColors.bg,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  children: [
                    const SizedBox(height: 140, child: AuroraBackground()),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Kumpulan Doa",
                              style: AppTypography.displayMedium.copyWith(color: Colors.white, fontSize: 28),
                            ),
                            Text(
                              "Doa sehari-hari sesuai sunnah",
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
              child: Column(
                children: [
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.md),
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      borderRadius: AppRadius.pill,
                      child: TextField(
                        onChanged: (v) => setState(() => _searchQuery = v),
                        style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary),
                        decoration: const InputDecoration(
                          hintText: 'Cari doa...',
                          prefixIcon: Icon(Icons.search, color: AppColors.textTertiary),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          filled: false,
                          contentPadding: EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ),
                  // Categories
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                      itemCount: _categories.length,
                      itemBuilder: (context, i) {
                        final cat = _categories[i];
                        final isActive = cat == _selectedCategory;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedCategory = cat),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              gradient: isActive ? AppColors.emeraldGradient : null,
                              color: isActive ? null : AppColors.bgSurface,
                              border: Border.all(color: isActive ? Colors.transparent : AppColors.borderSubtle),
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                            ),
                            child: Center(
                              child: Text(
                                cat,
                                style: AppTypography.labelMedium.copyWith(
                                  color: isActive ? Colors.white : AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
          ];
        },
        body: vm.isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.emerald))
            : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
                itemCount: filteredList.length,
                itemBuilder: (context, i) {
                  final doa = filteredList[i];
                  return AnimatedListItem(
                    index: i,
                    child: GlassCard(
                      margin: const EdgeInsets.only(bottom: AppSpacing.md),
                      padding: const EdgeInsets.all(AppSpacing.md),
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => DoaDetailPage(doa: doa)));
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.emerald.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(AppRadius.md),
                            ),
                            child: const Icon(Icons.front_hand_outlined, color: AppColors.emerald, size: 20),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(doa.doa, style: AppTypography.headingSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: AppColors.bgSurface,
                                        borderRadius: BorderRadius.circular(AppRadius.pill),
                                        border: Border.all(color: AppColors.borderSubtle),
                                      ),
                                      child: Text("Harian", style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary, fontSize: 10)),
                                    ),
                                    const Spacer(),
                                    const Icon(Icons.bookmark_border, color: AppColors.textTertiary, size: 16),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.share_outlined, color: AppColors.textTertiary, size: 16),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}