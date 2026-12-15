import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Baris menu pengaturan (Figma mk/MenuRow 9:793): kotak ikon, label, dan
/// panah kanan. [bahaya] = merah (Hapus Foto); [memuat] = indikator proses.
class MenuPengaturan extends StatelessWidget {
  const MenuPengaturan({
    super.key,
    required this.ikon,
    required this.label,
    required this.onTap,
    this.bahaya = false,
    this.memuat = false,
    this.panah = true,
  });

  final IconData ikon;
  final String label;

  /// Null = belum bisa diketuk.
  final VoidCallback? onTap;
  final bool bahaya;
  final bool memuat;

  /// Panah kanan; false untuk pilihan di bottom sheet.
  final bool panah;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(AppSpacing.radiusMenu));
    final warna = bahaya ? AppColors.keluar : AppColors.textSecondary;
    return InkWell(
      borderRadius: radius,
      onTap: memuat ? null : onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.menuPaddingVertikal,
        ),
        child: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: bahaya ? BadgeColors.red.background : AppColors.muted,
                borderRadius: BorderRadius.circular(AppSpacing.radiusKotakIkon),
              ),
              child: SizedBox.square(
                dimension: AppSpacing.kotakIkonMenu,
                child: Icon(ikon, size: AppSpacing.ikonMenu, color: warna),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                label,
                style: bahaya
                    ? AppTextStyles.menu.copyWith(color: AppColors.keluar)
                    : AppTextStyles.menu,
              ),
            ),
            if (memuat)
              const SizedBox.square(
                dimension: AppSpacing.loadingMini,
                child: CircularProgressIndicator(
                  strokeWidth: AppSpacing.loadingMiniStroke,
                ),
              )
            else if (panah)
              const Icon(
                Icons.chevron_right_rounded,
                size: AppSpacing.ikonChevron,
                color: AppColors.textSecondary,
              ),
          ],
        ),
      ),
    );
  }
}
