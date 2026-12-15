import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/models/kartu_anggota.dart';
import 'package:bank_sampah_nasabah/widgets/foto_profil.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_anggota.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

/// Ukuran kartu fisik 85,6 × 53,98 mm (BRD FR-09 AC-3).
const PdfPageFormat formatKartu = PdfPageFormat(
  85.6 * PdfPageFormat.mm,
  53.98 * PdfPageFormat.mm,
);

/// Nama file PDF, mis. "kartu-anggota-M.001.1.2021.pdf".
String namaFilePdfKartu(KartuAnggota kartu) {
  final id = kartu.idMember.replaceAll(RegExp(r'[^A-Za-z0-9.]'), '-');
  return 'kartu-anggota-${id.isEmpty ? 'nasabah' : id}.pdf';
}

/// PDF 2 halaman (depan, belakang) dari template dan data kartu, setara
/// html2canvas + jsPDF di web (PRD 10).
Future<Uint8List> buatPdfKartu(KartuAnggota kartu) async =>
    (await susunDokumenKartu(kartu)).save();

/// Dokumen sebelum disimpan; dipisah agar isinya bisa diuji.
Future<pw.Document> susunDokumenKartu(KartuAnggota kartu) async {
  final depan = await _gambarAset(KartuAnggotaDepan.template);
  final belakang = await _gambarAset(KartuAnggotaBelakang.gambar);
  final foto = await _foto(kartu.fotoUrl);
  final tebal = pw.Font.ttf(await rootBundle.load(_fontTebal));
  final sangatTebal = pw.Font.ttf(await rootBundle.load(_fontSangatTebal));

  // Posisi isian memakai koordinat desain kartu yang sama dengan layar.
  final skala = formatKartu.width / AppSpacing.kartuAnggotaLebar;
  final warna = PdfColor.fromInt(AppColors.teksKartuAnggota.toARGB32());
  final lebarTeks = formatKartu.width -
      (AppSpacing.kartuAnggotaTeksKiri + AppSpacing.kartuAnggotaFotoKiri) *
          skala;
  pw.Widget teks(String isi, double atas, pw.Font font, double ukuran) {
    return pw.Positioned(
      left: AppSpacing.kartuAnggotaTeksKiri * skala,
      top: atas * skala,
      child: pw.SizedBox(
        width: lebarTeks,
        child: pw.Text(
          isi,
          maxLines: 1,
          style:
              pw.TextStyle(font: font, fontSize: ukuran * skala, color: warna),
        ),
      ),
    );
  }

  final radiusFoto = AppSpacing.kartuAnggotaFotoRadius * skala;
  final dokumen = pw.Document(
    title: '${AppStrings.kartuAnggota} ${kartu.idMember}',
    author: AppStrings.appName,
  );
  dokumen.addPage(
    pw.Page(
      pageFormat: formatKartu,
      margin: pw.EdgeInsets.zero,
      build: (_) => pw.Stack(
        children: [
          pw.Positioned.fill(child: pw.Image(depan, fit: pw.BoxFit.cover)),
          pw.Positioned(
            left: AppSpacing.kartuAnggotaFotoKiri * skala,
            top: AppSpacing.kartuAnggotaFotoAtas * skala,
            child: pw.ClipRRect(
              horizontalRadius: radiusFoto,
              verticalRadius: radiusFoto,
              child: pw.Image(
                foto,
                width: AppSpacing.kartuAnggotaFotoLebar * skala,
                height: AppSpacing.kartuAnggotaFotoTinggi * skala,
                fit: pw.BoxFit.cover,
              ),
            ),
          ),
          teks(kartu.nama, AppSpacing.kartuAnggotaNamaAtas, sangatTebal,
              _ukuranNama),
          teks(kartu.idMember, AppSpacing.kartuAnggotaIdAtas, tebal,
              _ukuranIdMember),
          teks(kartu.kategori, AppSpacing.kartuAnggotaKategoriAtas, sangatTebal,
              _ukuranKategori),
        ],
      ),
    ),
  );
  dokumen.addPage(
    pw.Page(
      pageFormat: formatKartu,
      margin: pw.EdgeInsets.zero,
      build: (_) => pw.SizedBox.expand(
        child: pw.Image(belakang, fit: pw.BoxFit.cover),
      ),
    ),
  );
  return dokumen;
}

// Font dan ukuran teks sama dengan AppTextStyles.kartuNama/IdMember/Kategori.
const String _fontTebal = 'assets/fonts/Inter-Bold.ttf';
const String _fontSangatTebal = 'assets/fonts/Inter-ExtraBold.ttf';
const double _ukuranNama = 18;
const double _ukuranIdMember = 12;
const double _ukuranKategori = 16;

Future<pw.ImageProvider> _gambarAset(String aset) async =>
    pw.MemoryImage((await rootBundle.load(aset)).buffer.asUint8List());

/// Foto nasabah; foto default web bila kosong atau gagal diunduh.
Future<pw.ImageProvider> _foto(String? url) async {
  if (url != null) {
    try {
      return await networkImage(url);
    } on Exception {
      // Lanjut ke foto default.
    }
  }
  return _gambarAset(FotoProfil.fotoDefault);
}
