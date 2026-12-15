import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/state/privasi_saldo_state.dart';
import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Kartu saldo bergradien hijau (Figma 32:1233 / 9:736). Nominal dari
/// backend; ikon mata memakai pilihan bersama di [PrivasiSaldoState].
class KartuSaldo extends StatelessWidget {
  const KartuSaldo({
    super.key,
    required this.saldo,
    this.label = AppStrings.saldoAnda,
    this.tampilKeterangan = false,
    this.onLihatRiwayat,
    this.berdiri = false,
  });

  final int saldo;
  final String label;

  /// "Saldo dapat berubah sesuai transaksi yang dilakukan."
  final bool tampilKeterangan;

  /// Null = tanpa tautan "Lihat riwayat".
  final VoidCallback? onLihatRiwayat;

  /// True = kartu sendiri bersudut 16 dan berbayang (Riwayat); false =
  /// bagian atas kartu gabungan (Beranda).
  final bool berdiri;

  @override
  Widget build(BuildContext context) {
    final tersembunyi =
        context.select<PrivasiSaldoState, bool>((s) => s.tersembunyi);
    final onLihatRiwayat = this.onLihatRiwayat;
    const sudut = BorderRadius.all(Radius.circular(AppSpacing.radiusCard));
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: AppColors.saldoGradient,
        borderRadius: berdiri ? sudut : null,
        boxShadow: berdiri ? AppColors.shadowKartu : null,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.kartuSaldoPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(label, style: AppTextStyles.labelSaldo)),
                _TombolMata(tersembunyi: tersembunyi),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              tersembunyi ? AppStrings.saldoTersembunyi : formatRupiah(saldo),
              style: AppTextStyles.angkaSaldo,
            ),
            if (tampilKeterangan) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                AppStrings.keteranganSaldo,
                style: AppTextStyles.keteranganSaldo,
              ),
            ],
            if (onLihatRiwayat != null) ...[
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
          ],
        ),
      ),
    );
  }
}

class _TombolMata extends StatelessWidget {
  const _TombolMata({required this.tersembunyi});

  final bool tersembunyi;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: context.read<PrivasiSaldoState>().alihkan,
      tooltip:
          tersembunyi ? AppStrings.tampilkanSaldo : AppStrings.sembunyikanSaldo,
      icon: Icon(
        tersembunyi ? Icons.visibility_off_outlined : Icons.visibility_outlined,
      ),
      color: AppColors.primary50,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      style: IconButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
