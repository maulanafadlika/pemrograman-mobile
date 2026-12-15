import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/models/pencairan.dart';
import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:bank_sampah_nasabah/widgets/badge_pill.dart';
import 'package:bank_sampah_nasabah/widgets/item_status.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_putih.dart';
import 'package:flutter/material.dart';

/// Item riwayat pencairan (Figma ListItem 11:951): badge status + nominal
/// (merah bertanda minus bila mengurangi saldo), lalu tanggal · jam WIB dan
/// metode Tunai/Transfer.
class ItemPencairan extends StatelessWidget {
  const ItemPencairan({super.key, required this.pencairan});

  final Pencairan pencairan;

  @override
  Widget build(BuildContext context) {
    final p = pencairan;
    final tanggal = p.tanggal;
    return KartuPutih(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.itemPaddingVertikal,
      ),
      child: Column(
        children: [
          Row(
            children: [
              BadgePill(
                label: p.status.label,
                warna: warnaStatusPengajuan(p.status.kode),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  p.mengurangiSaldo
                      ? formatRupiahArah(p.nominal, masuk: false)
                      : formatRupiah(p.nominal),
                  style: p.mengurangiSaldo
                      ? AppTextStyles.jumlahRiwayat
                          .copyWith(color: AppColors.keluar)
                      : AppTextStyles.jumlahRiwayat,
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
                      : formatTanggalJamWib(tanggal),
                  style: AppTextStyles.teksMini,
                ),
              ),
              _Metode(metode: p.metode),
            ],
          ),
        ],
      ),
    );
  }
}

/// Ikon + label metode; metode tidak dikenal tidak ditampilkan.
class _Metode extends StatelessWidget {
  const _Metode({required this.metode});

  final MetodePencairan metode;

  @override
  Widget build(BuildContext context) {
    final (ikon, label) = switch (metode) {
      MetodePencairan.tunai => (
          Icons.payments_outlined,
          AppStrings.metodeTunai,
        ),
      MetodePencairan.transfer => (
          Icons.account_balance_outlined,
          AppStrings.metodeTransfer,
        ),
      MetodePencairan.lainnya => (null, null),
    };
    if (ikon == null || label == null) return const SizedBox.shrink();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          ikon,
          size: AppSpacing.ikonMetode,
          color: AppColors.textSecondary,
        ),
        const SizedBox(width: AppSpacing.xs),
        Text(label, style: AppTextStyles.teksMiniTebal),
      ],
    );
  }
}
