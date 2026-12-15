import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/widgets/menu_pengaturan.dart';
import 'package:flutter/material.dart';

/// Bottom sheet Ganti Foto (Figma C-02 11:1162): Pilih dari Galeri / Batal.
class SheetGantiFoto extends StatelessWidget {
  const SheetGantiFoto({super.key});

  /// True bila nasabah memilih "Pilih dari Galeri".
  static Future<bool> tampilkan(BuildContext context) async {
    final pilih = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: AppColors.surface,
      barrierColor: AppColors.scrim,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusSheet),
        ),
      ),
      builder: (_) => const SheetGantiFoto(),
    );
    return pilih ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sheetAtas,
          AppSpacing.lg,
          AppSpacing.sheetBawah,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: AppSpacing.pegangSheetLebar,
                height: AppSpacing.pegangSheetTinggi,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius:
                      BorderRadius.circular(AppSpacing.pegangSheetTinggi / 2),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sheetGap),
            Text(AppStrings.gantiFoto, style: AppTextStyles.judulSheet),
            const SizedBox(height: AppSpacing.sheetGap),
            Text(AppStrings.keteranganFoto, style: AppTextStyles.teksMini),
            const SizedBox(height: AppSpacing.sheetGap),
            MenuPengaturan(
              ikon: Icons.image_outlined,
              label: AppStrings.pilihDariGaleri,
              panah: false,
              onTap: () => navigator.pop(true),
            ),
            const SizedBox(height: AppSpacing.sheetGap),
            MenuPengaturan(
              ikon: Icons.close_rounded,
              label: AppStrings.batal,
              panah: false,
              onTap: () => navigator.pop(false),
            ),
          ],
        ),
      ),
    );
  }
}
