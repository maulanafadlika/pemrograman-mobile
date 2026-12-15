import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/models/penimbangan.dart';
import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:flutter/material.dart';

/// Rincian transaksi penimbangan yang dibuka (Figma 11:852): tabel item,
/// lalu Total Sampah, Jasa Angkut (−), Residu Kebijakan (−), Total Diterima.
class RincianPenimbangan extends StatelessWidget {
  const RincianPenimbangan({super.key, required this.penimbangan});

  final Penimbangan penimbangan;

  @override
  Widget build(BuildContext context) {
    final p = penimbangan;
    final jasaAngkut = p.jasaAngkut;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (p.items.isNotEmpty) ...[
          _TabelItem(items: p.items),
          const SizedBox(height: AppSpacing.rincianGap),
        ],
        _BarisRingkasan(
          label: AppStrings.totalSampah,
          nilai: formatRupiah(p.totalSampah),
        ),
        // BR-05: tidak ditampilkan untuk nasabah kategori PT (null dari API).
        if (jasaAngkut != null)
          _BarisRingkasan(
            label: AppStrings.jasaAngkut,
            nilai: formatRupiahArah(jasaAngkut, masuk: false),
            gayaNilai: AppTextStyles.potongan,
          ),
        _BarisRingkasan(
          label: AppStrings.residuKebijakan,
          nilai: formatRupiahArah(p.residuKebijakan, masuk: false),
          gayaNilai: AppTextStyles.potongan,
        ),
        const Divider(
          height: AppSpacing.rincianGap,
          thickness: AppSpacing.garisTipis,
          color: AppColors.border,
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                AppStrings.totalDiterima,
                style: AppTextStyles.labelTotal,
              ),
            ),
            Text(
              formatRupiah(p.totalDiterima),
              style: AppTextStyles.nilaiTotal,
            ),
          ],
        ),
      ],
    );
  }
}

/// Tabel KATEGORI · BERAT · SUBTOTAL berlatar abu-abu muda.
class _TabelItem extends StatelessWidget {
  const _TabelItem({required this.items});

  final List<ItemPenimbangan> items;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            _Baris(
              kiri: Text(
                AppStrings.kolomKategori,
                style: AppTextStyles.kepalaTabel,
              ),
              berat: AppStrings.kolomBerat,
              subtotal: AppStrings.kolomSubtotal,
              gayaBerat: AppTextStyles.kepalaTabel,
              gayaSubtotal: AppTextStyles.kepalaTabel,
            ),
            for (final item in items) ...[
              const SizedBox(height: AppSpacing.rincianGap),
              _Baris(
                kiri: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.kategori, style: AppTextStyles.isiKecilTebal),
                    const SizedBox(height: AppSpacing.sapaanGap),
                    Text(
                      AppStrings.hargaPerSatuan(
                        formatRupiah(item.harga),
                        item.satuan,
                      ),
                      style: AppTextStyles.hargaSatuan,
                    ),
                  ],
                ),
                berat: formatBerat(item.jumlah, satuan: item.satuan),
                subtotal: formatRupiah(item.subtotal),
                gayaBerat: AppTextStyles.isiKecil,
                gayaSubtotal: AppTextStyles.isiKecilSedang,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Satu baris tabel: kolom kiri lentur, berat dan subtotal rata kanan.
class _Baris extends StatelessWidget {
  const _Baris({
    required this.kiri,
    required this.berat,
    required this.subtotal,
    required this.gayaBerat,
    required this.gayaSubtotal,
  });

  final Widget kiri;
  final String berat;
  final String subtotal;
  final TextStyle gayaBerat;
  final TextStyle gayaSubtotal;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: kiri),
        const SizedBox(width: AppSpacing.sm),
        SizedBox(
          width: AppSpacing.kolomBerat,
          child: Text(berat, style: gayaBerat, textAlign: TextAlign.end),
        ),
        const SizedBox(width: AppSpacing.sm),
        SizedBox(
          width: AppSpacing.kolomSubtotal,
          child: Text(subtotal, style: gayaSubtotal, textAlign: TextAlign.end),
        ),
      ],
    );
  }
}

/// Baris ringkasan: label abu-abu di kiri, nilai di kanan.
class _BarisRingkasan extends StatelessWidget {
  const _BarisRingkasan({
    required this.label,
    required this.nilai,
    this.gayaNilai,
  });

  final String label;
  final String nilai;
  final TextStyle? gayaNilai;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.rincianGap),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppTextStyles.labelRingkasan)),
          Text(nilai, style: gayaNilai ?? AppTextStyles.isiKecilTebal),
        ],
      ),
    );
  }
}
