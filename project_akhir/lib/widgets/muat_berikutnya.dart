import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Footer daftar berhalaman (Figma 10:808): "Memuat lebih banyak…", atau
/// galat memuat halaman berikutnya + Coba lagi.
class MuatBerikutnya extends StatelessWidget {
  const MuatBerikutnya.memuat({super.key})
      : pesanGalat = null,
        onCobaLagi = null;

  const MuatBerikutnya.galat({
    super.key,
    required String pesan,
    required VoidCallback this.onCobaLagi,
  }) : pesanGalat = pesan;

  final String? pesanGalat;
  final VoidCallback? onCobaLagi;

  @override
  Widget build(BuildContext context) {
    final pesan = pesanGalat;
    if (pesan != null) {
      return Column(
        children: [
          Text(
            pesan,
            style: AppTextStyles.teksMiniTebal,
            textAlign: TextAlign.center,
          ),
          TextButton(
            onPressed: onCobaLagi,
            child: const Text(AppStrings.cobaLagi),
          ),
        ],
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox.square(
          dimension: AppSpacing.loadingMini,
          child: CircularProgressIndicator(
            strokeWidth: AppSpacing.loadingMiniStroke,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(AppStrings.memuatLebihBanyak, style: AppTextStyles.teksMiniTebal),
      ],
    );
  }
}
