import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/widgets/back_app_bar.dart';
import 'package:flutter/material.dart';

/// SEMENTARA: halaman yang dibuka dari drawer sebelum layarnya dikerjakan.
/// Diganti satu per satu oleh layar aslinya.
class SementaraPage extends StatelessWidget {
  const SementaraPage({super.key, required this.judul});

  final String judul;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackAppBar(judul: judul),
      body: KontenSementara(judul: judul),
    );
  }
}

/// SEMENTARA: isi tab atau halaman yang belum dikerjakan.
class KontenSementara extends StatelessWidget {
  const KontenSementara({super.key, required this.judul});

  final String judul;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(judul, style: AppTextStyles.judulHalaman),
            const SizedBox(height: AppSpacing.sm),
            Text(
              AppStrings.sedangDikerjakan,
              style: AppTextStyles.keterangan,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
