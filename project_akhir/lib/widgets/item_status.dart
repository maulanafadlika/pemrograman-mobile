import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/models/status_api.dart';
import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:bank_sampah_nasabah/widgets/badge_pill.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_putih.dart';
import 'package:flutter/material.dart';

/// Warna badge status pengajuan Konversi dan Pencairan (BRD 5.2):
/// 1 Menunggu kuning · 2 Disetujui & 3 Sudah Diserahkan/Diterima hijau ·
/// 4 Ditolak merah.
BadgeColors warnaStatusPengajuan(int kode) => switch (kode) {
      1 => BadgeColors.yellow,
      2 || 3 => BadgeColors.green,
      4 => BadgeColors.red,
      _ => BadgeColors.gray,
    };

/// Item daftar berstatus (Figma ListItem varian status 9:762): badge
/// status + nominal, lalu tanggal + jam WIB.
class ItemStatus extends StatelessWidget {
  const ItemStatus({
    super.key,
    required this.status,
    required this.warna,
    required this.nominal,
    required this.tanggal,
  });

  final StatusApi status;
  final BadgeColors warna;
  final int nominal;
  final DateTime? tanggal;

  @override
  Widget build(BuildContext context) {
    final tanggal = this.tanggal;
    return KartuPutih(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.itemPaddingVertikal,
      ),
      child: Column(
        children: [
          Row(
            children: [
              BadgePill(label: status.label, warna: warna),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  formatRupiah(nominal),
                  style: AppTextStyles.jumlahRiwayat,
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
              if (tanggal != null)
                Text(formatJam(tanggal), style: AppTextStyles.teksMiniTebal),
            ],
          ),
        ],
      ),
    );
  }
}
