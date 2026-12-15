import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Judul seksi dengan tautan opsional di kanan (Figma 9:790).
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.judul,
    this.onTautan,
    this.tautan = AppStrings.lihatSemua,
  });

  final String judul;

  /// Null = tanpa tautan.
  final VoidCallback? onTautan;
  final String tautan;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(judul, style: AppTextStyles.judulSeksi)),
        if (onTautan != null)
          InkWell(
            onTap: onTautan,
            borderRadius: BorderRadius.circular(AppSpacing.xs),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xs),
              child: Text(tautan, style: AppTextStyles.teksKecilTonjol),
            ),
          ),
      ],
    );
  }
}
