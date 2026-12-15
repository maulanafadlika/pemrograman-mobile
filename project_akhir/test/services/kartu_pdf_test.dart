import 'package:bank_sampah_nasabah/models/kartu_anggota.dart';
import 'package:bank_sampah_nasabah/services/kartu_pdf.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const kartu = KartuAnggota(
    nama: 'Budi',
    idMember: 'M.001.1.2021',
    kategori: 'UMUM',
  );

  test('PDF 2 halaman berukuran kartu fisik 85,6 × 53,98 mm', () async {
    final dokumen = await susunDokumenKartu(kartu);
    final isi = await dokumen.save();

    final halaman = dokumen.document.pdfPageList.pages;
    expect(halaman, hasLength(2));
    for (final h in halaman) {
      expect(h.pageFormat.width / PdfPageFormat.mm, closeTo(85.6, 0.01));
      expect(h.pageFormat.height / PdfPageFormat.mm, closeTo(53.98, 0.01));
    }
    expect(String.fromCharCodes(isi.take(5)), '%PDF-');
  });

  test('nama file dari ID member', () {
    expect(namaFilePdfKartu(kartu), 'kartu-anggota-M.001.1.2021.pdf');
    expect(
      namaFilePdfKartu(const KartuAnggota(
        nama: 'X',
        idMember: 'A/1 B',
        kategori: '',
      )),
      'kartu-anggota-A-1-B.pdf',
    );
    expect(
      namaFilePdfKartu(
          const KartuAnggota(nama: '', idMember: '', kategori: '')),
      'kartu-anggota-nasabah.pdf',
    );
  });
}
