import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/widgets/back_app_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

/// Membuka PDF yang sudah tersimpan (kartu anggota, manual book): pratinjau dengan tombol bagikan
/// dan cetak bawaan paket printing (bisa disimpan ke lokasi lain).
class PratinjauPdfPage extends StatelessWidget {
  const PratinjauPdfPage({
    super.key,
    required this.namaFile,
    required this.isi,
    this.judul = AppStrings.pratinjauKartu,
  });

  final String namaFile;
  final Uint8List isi;
  final String judul;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackAppBar(judul: judul),
      body: PdfPreview(
        build: (_) async => isi,
        pdfFileName: namaFile,
        canChangePageFormat: false,
        canChangeOrientation: false,
        canDebug: false,
        scrollViewDecoration: const BoxDecoration(color: AppColors.background),
      ),
    );
  }
}
