import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/models/jadwal.dart';
import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:bank_sampah_nasabah/widgets/badge_pill.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_putih.dart';
import 'package:flutter/material.dart';

/// Kartu jadwal pengangkutan (Figma 9:781): kotak tanggal, badge status,
/// tanggal panjang, dan catatan.
class KartuJadwal extends StatelessWidget {
  const KartuJadwal({super.key, required this.jadwal});

  final Jadwal jadwal;

  @override
  Widget build(BuildContext context) {
    final tanggal = jadwal.tanggal;
    final catatan = jadwal.catatan;
    final (label, warna) = _badge(jadwal.status);
    return KartuPutih(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          _KotakTanggal(tanggal: tanggal),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BadgePill(label: label, warna: warna),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  tanggal == null
                      ? AppStrings.tanpaTanggal
                      : formatTanggalPanjang(tanggal),
                  style: AppTextStyles.isiTebal,
                ),
                if (catatan != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(catatan, style: AppTextStyles.teksMini),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Hari Ini hijau, Akan Datang biru, Selesai abu-abu (CLAUDE.md).
  static (String, BadgeColors) _badge(StatusJadwal status) => switch (status) {
        StatusJadwal.hariIni => (AppStrings.jadwalHariIni, BadgeColors.green),
        StatusJadwal.akanDatang => (
            AppStrings.jadwalAkanDatang,
            BadgeColors.blue
          ),
        StatusJadwal.selesai => (AppStrings.jadwalSelesai, BadgeColors.gray),
        StatusJadwal.lainnya => (AppStrings.jenisLainnya, BadgeColors.gray),
      };
}

class _KotakTanggal extends StatelessWidget {
  const _KotakTanggal({required this.tanggal});

  final DateTime? tanggal;

  @override
  Widget build(BuildContext context) {
    final t = tanggal;
    return Container(
      width: AppSpacing.kotakTanggal,
      height: AppSpacing.kotakTanggal,
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMenu),
      ),
      alignment: Alignment.center,
      child: t == null
          ? Text(AppStrings.tanpaTanggal, style: AppTextStyles.tanggalJadwal)
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${t.day}', style: AppTextStyles.tanggalJadwal),
                Text(formatBulanPendek(t), style: AppTextStyles.bulanJadwal),
              ],
            ),
    );
  }
}
