import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_putih.dart';
import 'package:flutter/material.dart';

/// Grid 2 × 2 "FITUR UTAMA" di Beranda (Figma 10:638, 10:649).
class GridFitur extends StatelessWidget {
  const GridFitur({super.key});

  static const List<_Fitur> _fitur = [
    (
      Icons.sync,
      AppStrings.menuKonversi,
      BadgeColors.green,
      AppRoutes.konversi
    ),
    (
      Icons.scale_outlined,
      AppStrings.menuTransaksi,
      BadgeColors.green,
      AppRoutes.transaksi
    ),
    (
      Icons.account_balance_wallet_outlined,
      AppStrings.menuPencairan,
      BadgeColors.red,
      AppRoutes.pencairan
    ),
    (
      Icons.calendar_today_outlined,
      AppStrings.menuJadwal,
      BadgeColors.blue,
      AppRoutes.jadwal
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _baris(_fitur[0], _fitur[1]),
        const SizedBox(height: AppSpacing.lg),
        _baris(_fitur[2], _fitur[3]),
      ],
    );
  }

  /// Dua kartu sejajar dengan tinggi yang sama.
  Widget _baris(_Fitur kiri, _Fitur kanan) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _KartuFitur(fitur: kiri)),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: _KartuFitur(fitur: kanan)),
        ],
      ),
    );
  }
}

/// (ikon, label, warna kotak ikon, rute).
typedef _Fitur = (IconData, String, BadgeColors, String);

class _KartuFitur extends StatelessWidget {
  const _KartuFitur({required this.fitur});

  final _Fitur fitur;

  @override
  Widget build(BuildContext context) {
    final (ikon, label, warna, rute) = fitur;
    return KartuPutih(
      padding: const EdgeInsets.all(AppSpacing.lg),
      onTap: () => Navigator.of(context).pushNamed(rute),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSpacing.kotakIkonFitur,
            height: AppSpacing.kotakIkonFitur,
            decoration: BoxDecoration(
              color: warna.background,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMenu),
            ),
            child: Icon(ikon, size: AppSpacing.iconSize, color: warna.text),
          ),
          const SizedBox(height: AppSpacing.fiturGap),
          Text(label, style: AppTextStyles.isiTebal),
          const SizedBox(height: AppSpacing.fiturGap),
          const Spacer(),
          const Align(
            alignment: Alignment.centerRight,
            child: Icon(
              Icons.arrow_forward,
              size: AppSpacing.panahFitur,
              color: AppColors.masuk,
            ),
          ),
        ],
      ),
    );
  }
}
