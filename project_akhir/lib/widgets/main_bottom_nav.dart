import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Bottom navigation 3 tab (Figma mk/BottomNav 9:721):
/// Beranda · Riwayat · Kartu.
class MainBottomNav extends StatelessWidget {
  const MainBottomNav({
    super.key,
    required this.indeks,
    required this.onPilih,
  });

  /// Indeks tab aktif: 0 Beranda, 1 Riwayat, 2 Kartu.
  final int indeks;
  final ValueChanged<int> onPilih;

  static const List<(IconData, String)> _tab = [
    (Icons.home_outlined, AppStrings.tabBeranda),
    (Icons.format_list_bulleted, AppStrings.tabRiwayat),
    (Icons.credit_card_outlined, AppStrings.tabKartu),
  ];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: AppSpacing.bottomNavHeight,
          child: Row(
            children: [
              for (var i = 0; i < _tab.length; i++)
                Expanded(
                  child: _TabNav(
                    ikon: _tab[i].$1,
                    label: _tab[i].$2,
                    aktif: i == indeks,
                    onTap: () => onPilih(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabNav extends StatelessWidget {
  const _TabNav({
    required this.ikon,
    required this.label,
    required this.aktif,
    required this.onTap,
  });

  final IconData ikon;
  final String label;
  final bool aktif;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: aktif,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: AppSpacing.pilNavLebar,
              height: AppSpacing.pilNavTinggi,
              decoration: BoxDecoration(
                color: aktif ? AppColors.primary50 : null,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPilNav),
              ),
              child: Icon(
                ikon,
                size: AppSpacing.iconSize,
                color: aktif ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              label,
              style:
                  aktif ? AppTextStyles.labelNavAktif : AppTextStyles.labelNav,
            ),
          ],
        ),
      ),
    );
  }
}
