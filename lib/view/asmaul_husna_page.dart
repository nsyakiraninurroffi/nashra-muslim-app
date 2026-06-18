import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../components/aurora_background.dart';
import '../components/glass_card.dart';
import '../components/animated_list_item.dart';
import 'package:share_plus/share_plus.dart';

class AsmaulHusnaPage extends StatefulWidget {
  const AsmaulHusnaPage({super.key});

  @override
  State<AsmaulHusnaPage> createState() => _AsmaulHusnaPageState();
}

class _AsmaulHusnaPageState extends State<AsmaulHusnaPage> {
  String _searchQuery = '';

  // Complete 99 Asmaul Husna data
  static const List<Map<String, String>> _asmaulHusna = [
    {'nomor': '1', 'latin': 'Ar-Rahman', 'arab': 'الرَّحْمٰنُ', 'arti': 'Yang Maha Pengasih'},
    {'nomor': '2', 'latin': 'Ar-Rahim', 'arab': 'الرَّحِيْمُ', 'arti': 'Yang Maha Penyayang'},
    {'nomor': '3', 'latin': 'Al-Malik', 'arab': 'الْمَلِكُ', 'arti': 'Yang Maha Merajai'},
    {'nomor': '4', 'latin': 'Al-Quddus', 'arab': 'الْقُدُّوْسُ', 'arti': 'Yang Maha Suci'},
    {'nomor': '5', 'latin': 'As-Salam', 'arab': 'السَّلَامُ', 'arti': 'Yang Maha Memberi Kesejahteraan'},
    {'nomor': '6', 'latin': "Al-Mu'min", 'arab': 'الْمُؤْمِنُ', 'arti': 'Yang Maha Memberi Keamanan'},
    {'nomor': '7', 'latin': 'Al-Muhaimin', 'arab': 'الْمُهَيْمِنُ', 'arti': 'Yang Maha Pemelihara'},
    {'nomor': '8', 'latin': "Al-'Aziz", 'arab': 'الْعَزِيْزُ', 'arti': 'Yang Maha Perkasa'},
    {'nomor': '9', 'latin': 'Al-Jabbar', 'arab': 'الْجَبَّارُ', 'arti': 'Yang Memiliki Mutlak Kegagahan'},
    {'nomor': '10', 'latin': 'Al-Mutakabbir', 'arab': 'الْمُتَكَبِّرُ', 'arti': 'Yang Maha Megah'},
    {'nomor': '11', 'latin': 'Al-Khaliq', 'arab': 'الْخَالِقُ', 'arti': 'Yang Maha Pencipta'},
    {'nomor': '12', 'latin': "Al-Bari'", 'arab': 'الْبَارِئُ', 'arti': 'Yang Maha Melepaskan'},
    {'nomor': '13', 'latin': 'Al-Mushawwir', 'arab': 'الْمُصَوِّرُ', 'arti': 'Yang Maha Membentuk Rupa'},
    {'nomor': '14', 'latin': 'Al-Ghaffar', 'arab': 'الْغَفَّارُ', 'arti': 'Yang Maha Pengampun'},
    {'nomor': '15', 'latin': 'Al-Qahhar', 'arab': 'الْقَهَّارُ', 'arti': 'Yang Maha Memaksa'},
    {'nomor': '16', 'latin': 'Al-Wahhab', 'arab': 'الْوَهَّابُ', 'arti': 'Yang Maha Pemberi Karunia'},
    {'nomor': '17', 'latin': 'Ar-Razzaq', 'arab': 'الرَّزَّاقُ', 'arti': 'Yang Maha Pemberi Rezeki'},
    {'nomor': '18', 'latin': 'Al-Fattah', 'arab': 'الْفَتَّاحُ', 'arti': 'Yang Maha Pembuka'},
    {'nomor': '19', 'latin': "Al-'Alim", 'arab': 'الْعَلِيْمُ', 'arti': 'Yang Maha Mengetahui'},
    {'nomor': '20', 'latin': 'Al-Qabidh', 'arab': 'الْقَابِضُ', 'arti': 'Yang Maha Menyempitkan'},
    {'nomor': '21', 'latin': 'Al-Basith', 'arab': 'الْبَاسِطُ', 'arti': 'Yang Maha Melapangkan'},
    {'nomor': '22', 'latin': 'Al-Khafidh', 'arab': 'الْخَافِضُ', 'arti': 'Yang Maha Merendahkan'},
    {'nomor': '23', 'latin': "Ar-Rafi'", 'arab': 'الرَّافِعُ', 'arti': 'Yang Maha Meninggikan'},
    {'nomor': '24', 'latin': "Al-Mu'izz", 'arab': 'الْمُعِزُّ', 'arti': 'Yang Maha Memuliakan'},
    {'nomor': '25', 'latin': 'Al-Mudzill', 'arab': 'الْمُذِلُّ', 'arti': 'Yang Maha Menghinakan'},
    {'nomor': '26', 'latin': "As-Sami'", 'arab': 'السَّمِيْعُ', 'arti': 'Yang Maha Mendengar'},
    {'nomor': '27', 'latin': 'Al-Bashir', 'arab': 'الْبَصِيْرُ', 'arti': 'Yang Maha Melihat'},
    {'nomor': '28', 'latin': 'Al-Hakam', 'arab': 'الْحَكَمُ', 'arti': 'Yang Maha Menetapkan'},
    {'nomor': '29', 'latin': "Al-'Adl", 'arab': 'الْعَدْلُ', 'arti': 'Yang Maha Adil'},
    {'nomor': '30', 'latin': 'Al-Lathif', 'arab': 'اللَّطِيْفُ', 'arti': 'Yang Maha Lembut'},
    {'nomor': '31', 'latin': 'Al-Khabir', 'arab': 'الْخَبِيْرُ', 'arti': 'Yang Maha Mengenal'},
    {'nomor': '32', 'latin': 'Al-Halim', 'arab': 'الْحَلِيْمُ', 'arti': 'Yang Maha Penyantun'},
    {'nomor': '33', 'latin': "Al-'Azhim", 'arab': 'الْعَظِيْمُ', 'arti': 'Yang Maha Agung'},
    {'nomor': '34', 'latin': 'Al-Ghafur', 'arab': 'الْغَفُوْرُ', 'arti': 'Yang Maha Pengampun'},
    {'nomor': '35', 'latin': 'Asy-Syakur', 'arab': 'الشَّكُوْرُ', 'arti': 'Yang Maha Pembalas Budi'},
    {'nomor': '36', 'latin': "Al-'Aliyy", 'arab': 'الْعَلِيُّ', 'arti': 'Yang Maha Tinggi'},
    {'nomor': '37', 'latin': 'Al-Kabir', 'arab': 'الْكَبِيْرُ', 'arti': 'Yang Maha Besar'},
    {'nomor': '38', 'latin': 'Al-Hafizh', 'arab': 'الْحَفِيْظُ', 'arti': 'Yang Maha Memelihara'},
    {'nomor': '39', 'latin': 'Al-Muqit', 'arab': 'الْمُقِيْتُ', 'arti': 'Yang Maha Pemberi Kecukupan'},
    {'nomor': '40', 'latin': 'Al-Hasib', 'arab': 'الْحَسِيْبُ', 'arti': 'Yang Maha Membuat Perhitungan'},
    {'nomor': '41', 'latin': 'Al-Jalil', 'arab': 'الْجَلِيْلُ', 'arti': 'Yang Maha Mulia'},
    {'nomor': '42', 'latin': 'Al-Karim', 'arab': 'الْكَرِيْمُ', 'arti': 'Yang Maha Pemurah'},
    {'nomor': '43', 'latin': 'Ar-Raqib', 'arab': 'الرَّقِيْبُ', 'arti': 'Yang Maha Mengawasi'},
    {'nomor': '44', 'latin': 'Al-Mujib', 'arab': 'الْمُجِيْبُ', 'arti': 'Yang Maha Mengabulkan'},
    {'nomor': '45', 'latin': "Al-Wasi'", 'arab': 'الْوَاسِعُ', 'arti': 'Yang Maha Luas'},
    {'nomor': '46', 'latin': 'Al-Hakim', 'arab': 'الْحَكِيْمُ', 'arti': 'Yang Maha Bijaksana'},
    {'nomor': '47', 'latin': 'Al-Wadud', 'arab': 'الْوَدُوْدُ', 'arti': 'Yang Maha Mencintai'},
    {'nomor': '48', 'latin': 'Al-Majid', 'arab': 'الْمَجِيْدُ', 'arti': 'Yang Maha Mulia'},
    {'nomor': '49', 'latin': "Al-Ba'its", 'arab': 'الْبَاعِثُ', 'arti': 'Yang Maha Membangkitkan'},
    {'nomor': '50', 'latin': 'Asy-Syahid', 'arab': 'الشَّهِيْدُ', 'arti': 'Yang Maha Menyaksikan'},
    {'nomor': '51', 'latin': 'Al-Haqq', 'arab': 'الْحَقُّ', 'arti': 'Yang Maha Benar'},
    {'nomor': '52', 'latin': 'Al-Wakil', 'arab': 'الْوَكِيْلُ', 'arti': 'Yang Maha Memelihara'},
    {'nomor': '53', 'latin': 'Al-Qawiyy', 'arab': 'الْقَوِيُّ', 'arti': 'Yang Maha Kuat'},
    {'nomor': '54', 'latin': 'Al-Matin', 'arab': 'الْمَتِيْنُ', 'arti': 'Yang Maha Kokoh'},
    {'nomor': '55', 'latin': 'Al-Waliyy', 'arab': 'الْوَلِيُّ', 'arti': 'Yang Maha Melindungi'},
    {'nomor': '56', 'latin': 'Al-Hamid', 'arab': 'الْحَمِيْدُ', 'arti': 'Yang Maha Terpuji'},
    {'nomor': '57', 'latin': 'Al-Muhshi', 'arab': 'الْمُحْصِيُّ', 'arti': 'Yang Maha Menghitung'},
    {'nomor': '58', 'latin': "Al-Mubdi'", 'arab': 'الْمُبْدِئُ', 'arti': 'Yang Maha Memulai'},
    {'nomor': '59', 'latin': "Al-Mu'id", 'arab': 'الْمُعِيْدُ', 'arti': 'Yang Maha Mengembalikan'},
    {'nomor': '60', 'latin': 'Al-Muhyi', 'arab': 'الْمُحْيِيْ', 'arti': 'Yang Maha Menghidupkan'},
    {'nomor': '61', 'latin': 'Al-Mumit', 'arab': 'الْمُمِيْتُ', 'arti': 'Yang Maha Mematikan'},
    {'nomor': '62', 'latin': 'Al-Hayy', 'arab': 'الْحَيُّ', 'arti': 'Yang Maha Hidup'},
    {'nomor': '63', 'latin': 'Al-Qayyum', 'arab': 'الْقَيُّوْمُ', 'arti': 'Yang Maha Berdiri Sendiri'},
    {'nomor': '64', 'latin': 'Al-Wajid', 'arab': 'الْوَاجِدُ', 'arti': 'Yang Maha Menemukan'},
    {'nomor': '65', 'latin': 'Al-Majid', 'arab': 'الْمَاجِدُ', 'arti': 'Yang Maha Mulia'},
    {'nomor': '66', 'latin': 'Al-Wahid', 'arab': 'الْوَاحِدُ', 'arti': 'Yang Maha Esa'},
    {'nomor': '67', 'latin': 'Al-Ahad', 'arab': 'الْاَحَدُ', 'arti': 'Yang Maha Tunggal'},
    {'nomor': '68', 'latin': 'Ash-Shamad', 'arab': 'الصَّمَدُ', 'arti': 'Yang Maha Dibutuhkan'},
    {'nomor': '69', 'latin': 'Al-Qadir', 'arab': 'الْقَادِرُ', 'arti': 'Yang Maha Menentukan'},
    {'nomor': '70', 'latin': 'Al-Muqtadir', 'arab': 'الْمُقْتَدِرُ', 'arti': 'Yang Maha Berkuasa'},
    {'nomor': '71', 'latin': 'Al-Muqaddim', 'arab': 'الْمُقَدِّمُ', 'arti': 'Yang Maha Mendahulukan'},
    {'nomor': '72', 'latin': "Al-Mu'akhkhir", 'arab': 'الْمُؤَخِّرُ', 'arti': 'Yang Maha Mengakhirkan'},
    {'nomor': '73', 'latin': 'Al-Awwal', 'arab': 'الْاَوَّلُ', 'arti': 'Yang Maha Awal'},
    {'nomor': '74', 'latin': 'Al-Akhir', 'arab': 'الْاٰخِرُ', 'arti': 'Yang Maha Akhir'},
    {'nomor': '75', 'latin': 'Azh-Zhahir', 'arab': 'الظَّاهِرُ', 'arti': 'Yang Maha Nyata'},
    {'nomor': '76', 'latin': 'Al-Bathin', 'arab': 'الْبَاطِنُ', 'arti': 'Yang Maha Tersembunyi'},
    {'nomor': '77', 'latin': 'Al-Wali', 'arab': 'الْوَالِيْ', 'arti': 'Yang Maha Memerintah'},
    {'nomor': '78', 'latin': "Al-Muta'ali", 'arab': 'الْمُتَعَالِيْ', 'arti': 'Yang Maha Tinggi'},
    {'nomor': '79', 'latin': 'Al-Barr', 'arab': 'الْبَرُّ', 'arti': 'Yang Maha Penderma'},
    {'nomor': '80', 'latin': 'At-Tawwab', 'arab': 'التَّوَّابُ', 'arti': 'Yang Maha Penerima Taubat'},
    {'nomor': '81', 'latin': 'Al-Muntaqim', 'arab': 'الْمُنْتَقِمُ', 'arti': 'Yang Maha Pemberi Balasan'},
    {'nomor': '82', 'latin': "Al-'Afuww", 'arab': 'الْعَفُوُّ', 'arti': 'Yang Maha Pemaaf'},
    {'nomor': '83', 'latin': "Ar-Ra'uf", 'arab': 'الرَّؤُوْفُ', 'arti': 'Yang Maha Pengasih'},
    {'nomor': '84', 'latin': 'Malik al-Mulk', 'arab': 'مَالِكُ الْمُلْكِ', 'arti': 'Pemilik Kerajaan'},
    {'nomor': '85', 'latin': 'Dzul Jalali wal Ikram', 'arab': 'ذُوالْجَلَالِ وَالْاِكْرَامِ', 'arti': 'Pemilik Kebesaran dan Kemuliaan'},
    {'nomor': '86', 'latin': 'Al-Muqsith', 'arab': 'الْمُقْسِطُ', 'arti': 'Yang Maha Pemberi Keadilan'},
    {'nomor': '87', 'latin': "Al-Jami'", 'arab': 'الْجَامِعُ', 'arti': 'Yang Maha Mengumpulkan'},
    {'nomor': '88', 'latin': 'Al-Ghaniyy', 'arab': 'الْغَنِيُّ', 'arti': 'Yang Maha Kaya'},
    {'nomor': '89', 'latin': 'Al-Mughni', 'arab': 'الْمُغْنِيُّ', 'arti': 'Yang Maha Pemberi Kekayaan'},
    {'nomor': '90', 'latin': "Al-Mani'", 'arab': 'الْمَانِعُ', 'arti': 'Yang Maha Mencegah'},
    {'nomor': '91', 'latin': 'Adh-Dharr', 'arab': 'الضَّارُّ', 'arti': 'Yang Maha Penimpa Mudarat'},
    {'nomor': '92', 'latin': "An-Nafi'", 'arab': 'النَّافِعُ', 'arti': 'Yang Maha Pemberi Manfaat'},
    {'nomor': '93', 'latin': 'An-Nur', 'arab': 'النُّوْرُ', 'arti': 'Yang Maha Bercahaya'},
    {'nomor': '94', 'latin': 'Al-Hadi', 'arab': 'الْهَادِيْ', 'arti': 'Yang Maha Pemberi Petunjuk'},
    {'nomor': '95', 'latin': "Al-Badi'", 'arab': 'الْبَدِيْعُ', 'arti': 'Yang Maha Pencipta'},
    {'nomor': '96', 'latin': 'Al-Baqi', 'arab': 'الْبَاقِيْ', 'arti': 'Yang Maha Kekal'},
    {'nomor': '97', 'latin': 'Al-Warits', 'arab': 'الْوَارِثُ', 'arti': 'Yang Maha Pewaris'},
    {'nomor': '98', 'latin': 'Ar-Rasyid', 'arab': 'الرَّشِيْدُ', 'arti': 'Yang Maha Pandai'},
    {'nomor': '99', 'latin': 'Ash-Shabur', 'arab': 'الصَّبُوْرُ', 'arti': 'Yang Maha Penyabar'},
  ];

  void _showDetailBottomSheet(BuildContext context, Map<String, String> item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.5,
          minChildSize: 0.3,
          maxChildSize: 0.8,
          builder: (_, controller) {
            return Container(
              decoration: const BoxDecoration(
                color: AppColors.bg,
                borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xxl)),
              ),
              child: Stack(
                children: [
                  const Positioned.fill(child: AuroraBackground()),
                  GlassCard(
                    margin: EdgeInsets.zero,
                    borderRadius: AppRadius.xxl,
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: ListView(
                      controller: controller,
                      children: [
                        Center(
                          child: Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppColors.borderMuted,
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        // Number badge
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.emerald.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                              border: Border.all(color: AppColors.emerald.withOpacity(0.3)),
                            ),
                            child: Text(
                              "No. ${item['nomor']}",
                              style: AppTypography.labelMedium.copyWith(color: AppColors.emerald),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Text(
                          item['arab']!,
                          style: AppTypography.displayLarge.copyWith(
                            fontFamily: 'Scheherazade New',
                            color: AppColors.gold,
                            fontSize: 42,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          item['latin']!,
                          style: AppTypography.headingLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          item['arti']!,
                          style: AppTypography.bodyLarge.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.8,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.share_outlined, color: AppColors.emerald),
                              onPressed: () {
                                Share.share(
                                  '"${item['arab']}"\n\n${item['latin']} - ${item['arti']}\n(Nashra - Asmaul Husna No. ${item['nomor']})',
                                  subject: 'Asmaul Husna',
                                );
                              },
                            ),
                            const SizedBox(width: 16),
                            IconButton(
                              icon: const Icon(Icons.volume_up_outlined, color: AppColors.emerald),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Row(
                                      children: [
                                        const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
                                        const SizedBox(width: 12),
                                        Text("Memutar audio ${item['latin']}...", style: AppTypography.bodySmall.copyWith(color: Colors.white)),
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
                            const SizedBox(width: 16),
                            IconButton(
                              icon: const Icon(Icons.bookmark_border, color: AppColors.emerald),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("${item['latin']} berhasil disimpan ke Koleksi Anda", style: AppTypography.bodySmall.copyWith(color: Colors.white)),
                                    backgroundColor: AppColors.emerald,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Align(
                          alignment: Alignment.center,
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppColors.emerald),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
                            ),
                            child: Text("Tutup", style: AppTypography.labelMedium.copyWith(color: AppColors.emerald)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredList = _asmaulHusna.where((item) {
      return item['latin']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
             item['arti']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
             item['nomor']!.contains(_searchQuery);
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Asmaul Husna", style: AppTypography.headingMedium),
            Text("99 Nama Allah", style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary)),
          ],
        ),
      ),
      body: Stack(
        children: [
          const AuroraBackground(),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  borderRadius: AppRadius.pill,
                  child: TextField(
                    onChanged: (v) => setState(() => _searchQuery = v),
                    style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary),
                    decoration: const InputDecoration(
                      hintText: 'Cari Asmaul Husna...',
                      prefixIcon: Icon(Icons.search, color: AppColors.textTertiary),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.only(
                    left: AppSpacing.lg,
                    right: AppSpacing.lg,
                    top: AppSpacing.sm,
                    bottom: 120,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    final item = filteredList[index];
                    return AnimatedListItem(
                      index: index,
                      child: GlassCard(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        onTap: () => _showDetailBottomSheet(context, item),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Number badge
                            Align(
                              alignment: Alignment.topRight,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.emerald.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(AppRadius.pill),
                                ),
                                child: Text(
                                  item['nomor']!,
                                  style: AppTypography.labelSmall.copyWith(color: AppColors.emerald, fontSize: 10),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            // Arabic text
                            Flexible(
                              flex: 3,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  item['arab']!,
                                  style: AppTypography.arabicLarge.copyWith(
                                    color: AppColors.gold,
                                    fontSize: 28,
                                    height: 1.6,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            // Divider
                            Container(
                              width: 40,
                              height: 1.5,
                              decoration: BoxDecoration(
                                gradient: AppColors.emeraldGradient,
                                borderRadius: BorderRadius.circular(1),
                              ),
                            ),
                            const SizedBox(height: 6),
                            // Latin name
                            Text(
                              item['latin']!,
                              style: AppTypography.headingSmall.copyWith(fontSize: 13),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            // Meaning
                            Text(
                              item['arti']!,
                              style: AppTypography.bodySmall.copyWith(
                                color: AppColors.textSecondary,
                                fontSize: 11,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
