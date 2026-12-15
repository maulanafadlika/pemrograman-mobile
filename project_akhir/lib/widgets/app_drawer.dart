import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/widgets/logo_bank_sampah.dart';
import 'package:flutter/material.dart';

/// Drawer menu (Figma C-01 10:871). Gaya panel & overlay dari tema.
class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.berandaAktif,
    required this.onBeranda,
    required this.onProfil,
  });

  /// Menu Beranda disorot bila tab Beranda sedang tampil.
  final bool berandaAktif;

  /// Kembali ke tab Beranda; drawer sudah ditutup sebelum dipanggil.
  final VoidCallback onBeranda;

  /// Buka Profil lewat layar utama; drawer sudah ditutup sebelum dipanggil.
  final VoidCallback onProfil;

  static const String ilustrasiFooter = 'assets/images/garbage.png';

  static const List<(IconData, String, String)> _menuHalaman = [
    (Icons.sync, AppStrings.menuKonversi, AppRoutes.konversi),
    (Icons.scale_outlined, AppStrings.menuTransaksi, AppRoutes.transaksi),
    (
      Icons.account_balance_wallet_outlined,
      AppStrings.menuPencairan,
      AppRoutes.pencairan,
    ),
    (Icons.calendar_today_outlined, AppStrings.menuJadwal, AppRoutes.jadwal),
  ];

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const _HeaderDrawer(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  _MenuDrawer(
                    ikon: Icons.home_outlined,
                    label: AppStrings.menuBeranda,
                    aktif: berandaAktif,
                    onTap: () {
                      navigator.pop();
                      onBeranda();
                    },
                  ),
                  for (final (ikon, label, route) in _menuHalaman) ...[
                    const SizedBox(height: AppSpacing.xs),
                    _MenuDrawer(
                      ikon: ikon,
                      label: label,
                      onTap: () => navigator
                        ..pop()
                        ..pushNamed(route),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.xs),
                  _MenuDrawer(
                    ikon: Icons.person_outline,
                    label: AppStrings.menuProfil,
                    onTap: () {
                      navigator.pop();
                      onProfil();
                    },
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: _FooterDrawer(),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderDrawer extends StatelessWidget {
  const _HeaderDrawer();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.drawerHeaderVertikal,
      ),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Image.asset(LogoBankSampah.asset, height: AppSpacing.logoDrawer),
          const SizedBox(width: AppSpacing.drawerHeaderGap),
          Expanded(
            child: Text(
              AppStrings.namaBankSampah,
              style: AppTextStyles.judulDrawer,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            iconSize: AppSpacing.iconSize,
            color: AppColors.textSecondary,
            tooltip: AppStrings.tutupMenu,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            style: IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class _MenuDrawer extends StatelessWidget {
  const _MenuDrawer({
    required this.ikon,
    required this.label,
    required this.onTap,
    this.aktif = false,
  });

  final IconData ikon;
  final String label;
  final VoidCallback onTap;
  final bool aktif;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(AppSpacing.radiusMenu));
    return Material(
      color: aktif ? AppColors.primary50 : Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.menuPaddingVertikal,
          ),
          child: Row(
            children: [
              SizedBox.square(
                dimension: AppSpacing.kotakIkonMenu,
                child: Icon(
                  ikon,
                  size: AppSpacing.ikonMenu,
                  color: aktif ? AppColors.primary : AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  label,
                  style: aktif ? AppTextStyles.menuAktif : AppTextStyles.menu,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterDrawer extends StatelessWidget {
  const _FooterDrawer();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        border: Border.all(color: BadgeColors.green.border),
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Text(
              AppStrings.footerDrawer,
              style: AppTextStyles.footerDrawer,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Image.asset(
            AppDrawer.ilustrasiFooter,
            width: AppSpacing.ilustrasiFooter,
            height: AppSpacing.ilustrasiFooter,
          ),
        ],
      ),
    );
  }
}
