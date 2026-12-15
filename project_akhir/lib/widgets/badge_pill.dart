import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Badge pill untuk jenis transaksi dan status (Figma 9:644):
/// latar warna-100, teks warna-800, border warna-200.
class BadgePill extends StatelessWidget {
  const BadgePill({super.key, required this.label, required this.warna});

  final String label;
  final BadgeColors warna;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: warna.background,
        shape: StadiumBorder(side: BorderSide(color: warna.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.badgeHorizontal,
          vertical: AppSpacing.badgeVertikal,
        ),
        child: Text(
          label,
          style: AppTextStyles.badge.copyWith(color: warna.text),
        ),
      ),
    );
  }
}
