import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/models/penimbangan.dart';
import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:bank_sampah_nasabah/widgets/badge_pill.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_putih.dart';
import 'package:bank_sampah_nasabah/widgets/rincian_penimbangan.dart';
import 'package:flutter/material.dart';

/// Warna badge status transaksi penimbangan (PRD 5.5, BRD 5.2):
/// 0 Proses kuning · 1 Menunggu biru · 2 Selesai hijau ·
/// 4 Bagi Hasil Pengurus oranye.
BadgeColors warnaStatusPenimbangan(int kode) => switch (kode) {
      0 => BadgeColors.yellow,
      1 => BadgeColors.blue,
      2 => BadgeColors.green,
      4 => BadgeColors.orange,
      _ => BadgeColors.gray,
    };

/// Kartu transaksi penimbangan (Figma TransaksiCard 9:772): tanggal + panah,
/// badge status + total diterima; diketuk untuk membuka/menutup rincian.
class KartuPenimbangan extends StatelessWidget {
  const KartuPenimbangan({
    super.key,
    required this.penimbangan,
    required this.terbuka,
    required this.onTap,
  });

  static const Duration _durasi = Duration(milliseconds: 200);

  final Penimbangan penimbangan;
  final bool terbuka;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = penimbangan;
    final tanggal = p.tanggal;
    return KartuPutih(
      onTap: onTap,
      warnaBorder: terbuka ? BadgeColors.blue.border : AppColors.border,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.itemPaddingVertikal,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  tanggal == null
                      ? AppStrings.tanpaTanggal
                      : formatTanggal(tanggal),
                  style: AppTextStyles.isiTebal,
                ),
              ),
              AnimatedRotation(
                turns: terbuka ? 0.5 : 0,
                duration: _durasi,
                child: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: AppSpacing.iconSize,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              BadgePill(
                label: p.status.label,
                warna: warnaStatusPenimbangan(p.status.kode),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  formatRupiah(p.totalDiterima),
                  style: AppTextStyles.jumlahRiwayat,
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          AnimatedSize(
            duration: _durasi,
            alignment: Alignment.topCenter,
            child: terbuka
                ? Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.rincianGap),
                    child: RincianPenimbangan(penimbangan: p),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
