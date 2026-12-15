import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Kondisi data yang belum bisa ditampilkan: memuat atau galat + Coba lagi
/// (PRD 6, aturan umum).
class KeadaanMuat extends StatelessWidget {
  const KeadaanMuat.memuat({super.key})
      : pesanGalat = null,
        onCobaLagi = null;

  const KeadaanMuat.galat({
    super.key,
    required String pesan,
    required VoidCallback this.onCobaLagi,
  }) : pesanGalat = pesan;

  final String? pesanGalat;
  final VoidCallback? onCobaLagi;

  @override
  Widget build(BuildContext context) {
    final pesan = pesanGalat;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
      child: pesan == null
          ? Column(
              children: [
                const SizedBox.square(
                  dimension: AppSpacing.loadingSplash,
                  child: CircularProgressIndicator(
                    strokeWidth: AppSpacing.loadingStroke,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(AppStrings.memuat, style: AppTextStyles.teksMemuat),
              ],
            )
          : Column(
              children: [
                Text(
                  pesan,
                  style: AppTextStyles.keterangan,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.lg),
                OutlinedButton(
                  onPressed: onCobaLagi,
                  child: const Text(AppStrings.cobaLagi),
                ),
              ],
            ),
    );
  }
}

/// Pesan saat daftar kosong.
class PesanKosong extends StatelessWidget {
  const PesanKosong({super.key, required this.pesan});

  final String pesan;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Text(
        pesan,
        style: AppTextStyles.keterangan,
        textAlign: TextAlign.center,
      ),
    );
  }
}
