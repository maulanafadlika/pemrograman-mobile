import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:flutter/material.dart';

/// Bagian atas kartu saldo bergradien hijau (Figma 32:1233). Nominal dari
/// backend; ikon mata menampilkan/menyembunyikan nominal.
class KartuSaldo extends StatelessWidget {
  const KartuSaldo({
    super.key,
    required this.saldo,
    required this.tersembunyi,
    required this.onAlihkan,
    required this.onLihatRiwayat,
  });

  final int saldo;
  final bool tersembunyi;
  final VoidCallback onAlihkan;
  final VoidCallback onLihatRiwayat;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppColors.saldoGradient),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.kartuSaldoPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.saldoAnda,
                    style: AppTextStyles.labelSaldo,
                  ),
                ),
                IconButton(
                  onPressed: onAlihkan,
                  tooltip: tersembunyi
                      ? AppStrings.tampilkanSaldo
                      : AppStrings.sembunyikanSaldo,
                  icon: Icon(
                    tersembunyi
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                  color: AppColors.primary50,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  style: IconButton.styleFrom(
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              tersembunyi ? AppStrings.saldoTersembunyi : formatRupiah(saldo),
              style: AppTextStyles.angkaSaldo,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(AppStrings.keteranganSaldo,
                style: AppTextStyles.keteranganSaldo),
            const SizedBox(height: AppSpacing.xs),
            GestureDetector(
              onTap: onLihatRiwayat,
              behavior: HitTestBehavior.opaque,
              child: Text(
                AppStrings.lihatRiwayat,
                style: AppTextStyles.tautanSaldo,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
