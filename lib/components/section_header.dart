import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';
import '../constants/app_theme.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const SectionHeader({
    super.key,
    required this.title,
    this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTypography.headingMedium),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            child: const Text('Lihat Semua', style: TextStyle(color: AppColors.gold, fontSize: 12)),
          ),
      ],
    );
  }
}
