import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:flutter/material.dart';

/// Tombol utama hijau (Figma mk/Button Primary 9:722) yang menampilkan
/// indikator loading dan nonaktif selama [loading].
class LoadingButton extends StatelessWidget {
  const LoadingButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: loading ? null : onPressed,
      child: loading
          ? const SizedBox.square(
              dimension: AppSpacing.loadingKecil,
              child: CircularProgressIndicator(
                strokeWidth: AppSpacing.loadingStroke,
                color: AppColors.onPrimary,
              ),
            )
          : Text(label),
    );
  }
}
