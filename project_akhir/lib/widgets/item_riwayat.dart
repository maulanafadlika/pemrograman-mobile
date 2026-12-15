import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/models/mutasi_saldo.dart';
import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:bank_sampah_nasabah/widgets/badge_pill.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_putih.dart';
import 'package:flutter/material.dart';

/// Satu baris riwayat saldo (Figma 9:771): badge jenis, jumlah ±, tanggal,
/// dan saldo berjalan dari backend.
class ItemRiwayat extends StatelessWidget {
  const ItemRiwayat({super.key, required this.mutasi});

  final MutasiSaldo mutasi;

  @override
  Widget build(BuildContext context) {
    final tanggal = mutasi.tanggal;
    final (label, warna) = _badge(mutasi.jenis);
    return KartuPutih(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.itemPaddingVertikal,
      ),
      child: Column(
        children: [
          Row(
            children: [
              BadgePill(label: label, warna: warna),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  formatRupiahArah(mutasi.jumlah, masuk: mutasi.masuk),
                  style: AppTextStyles.jumlahRiwayat.copyWith(
                    color: mutasi.masuk ? AppColors.masuk : AppColors.keluar,
                  ),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.labelGap),
          Row(
            children: [
              Expanded(
                child: Text(
                  tanggal == null
                      ? AppStrings.tanpaTanggal
                      : formatTanggal(tanggal),
                  style: AppTextStyles.teksMini,
                ),
              ),
              Text(
                '${AppStrings.saldoBerjalan} '
                '${formatRupiah(mutasi.saldoBerjalan)}',
                style: AppTextStyles.teksMiniTebal,
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Label dan warna badge per jenis (CLAUDE.md, Design tokens).
  static (String, BadgeColors) _badge(JenisMutasi jenis) => switch (jenis) {
        JenisMutasi.penimbangan => (
            AppStrings.jenisPenimbangan,
            BadgeColors.green
          ),
        JenisMutasi.konversi => (AppStrings.jenisKonversi, BadgeColors.purple),
        JenisMutasi.pencairan => (AppStrings.jenisPencairan, BadgeColors.red),
        JenisMutasi.penyesuaian => (
            AppStrings.jenisPenyesuaian,
            BadgeColors.blue
          ),
        JenisMutasi.jasaAngkut => (
            AppStrings.jenisJasaAngkut,
            BadgeColors.indigo
          ),
        JenisMutasi.bagiHasil => (
            AppStrings.jenisBagiHasil,
            BadgeColors.yellow
          ),
        JenisMutasi.lainnya => (AppStrings.jenisLainnya, BadgeColors.gray),
      };
}
