import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Kotak peringatan kuning dengan ikon (Figma mk/InfoBox Peringatan 9:806).
class KotakPeringatan extends StatelessWidget {
  const KotakPeringatan({super.key, required this.pesan});

  final String pesan;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.peringatanBg,
        border: Border.all(color: BadgeColors.yellow.border),
        borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.infoHorizontal,
          vertical: AppSpacing.infoVertikal,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              size: AppSpacing.ikonInfo,
              color: AppColors.peringatanText,
            ),
            const SizedBox(width: AppSpacing.infoGap),
            Expanded(child: Text(pesan, style: AppTextStyles.peringatan)),
          ],
        ),
      ),
    );
  }
}
