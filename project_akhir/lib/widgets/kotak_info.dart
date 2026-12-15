import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Kotak pesan berikon (Figma mk/InfoBox): varian peringatan kuning
/// (9:806) dan info hijau (9:801).
class KotakInfo extends StatelessWidget {
  const KotakInfo.peringatan({super.key, required this.pesan})
      : _latar = AppColors.peringatanBg,
        _bingkai = BadgeColors.yellow,
        _ikon = Icons.warning_amber_rounded,
        _warnaIkon = AppColors.peringatanText,
        _info = false;

  const KotakInfo.info({super.key, required this.pesan})
      : _latar = AppColors.infoBg,
        _bingkai = BadgeColors.green,
        _ikon = Icons.info_outline_rounded,
        _warnaIkon = AppColors.infoText,
        _info = true;

  final String pesan;
  final Color _latar;

  /// Sumber warna border (warna-200).
  final BadgeColors _bingkai;
  final IconData _ikon;
  final Color _warnaIkon;
  final bool _info;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _latar,
        border: Border.all(color: _bingkai.border),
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
            Icon(_ikon, size: AppSpacing.ikonInfo, color: _warnaIkon),
            const SizedBox(width: AppSpacing.infoGap),
            Expanded(
              child: Text(
                pesan,
                style: _info ? AppTextStyles.info : AppTextStyles.peringatan,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
