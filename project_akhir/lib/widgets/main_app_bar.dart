import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/widgets/foto_profil.dart';
import 'package:bank_sampah_nasabah/widgets/logo_bank_sampah.dart';
import 'package:flutter/material.dart';

/// App bar layar utama (Figma mk/AppBar Utama 9:656):
/// ☰ · logo + "BANK SAMPAH" · foto profil (→ Profil).
class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MainAppBar({super.key, required this.onFotoProfil});

  final VoidCallback onFotoProfil;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      shape: const Border(bottom: BorderSide(color: AppColors.border)),
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu),
          iconSize: AppSpacing.iconSize,
          tooltip: AppStrings.bukaMenu,
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: const LogoBankSampah(),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: AppSpacing.sm),
          child: IconButton(
            tooltip: AppStrings.menuProfil,
            onPressed: onFotoProfil,
            icon: const FotoProfil(ukuran: AppSpacing.fotoProfilAppBar),
          ),
        ),
      ],
    );
  }
}
