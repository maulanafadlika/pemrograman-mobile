import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// App bar halaman yang dibuka dari drawer/menu (Figma mk/AppBar Kembali
/// 9:665): ← + judul. Halaman ini tidak memakai bottom navigation.
class BackAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BackAppBar({super.key, required this.judul});

  final String judul;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      shape: const Border(bottom: BorderSide(color: AppColors.border)),
      centerTitle: false,
      titleSpacing: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        iconSize: AppSpacing.iconSize,
        tooltip: AppStrings.kembali,
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      title: Text(judul, style: AppTextStyles.judulAppBar),
    );
  }
}
