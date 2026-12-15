import 'dart:typed_data';

import 'package:bank_sampah_nasabah/data/dummy_kartu_repository.dart';
import 'package:bank_sampah_nasabah/models/kartu_anggota.dart';
import 'package:bank_sampah_nasabah/services/penyimpanan_file.dart';
import 'package:bank_sampah_nasabah/state/kartu_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final pdfPalsu = Uint8List.fromList([1, 2, 3]);

  KartuState buatState({
    PembuatPdfKartu? buatPdf,
    PenyimpanPdf? simpanPdf,
  }) {
    return KartuState(
      DummyKartuRepository(jeda: Duration.zero),
      buatPdf: buatPdf ?? (_) async => pdfPalsu,
      simpanPdf: simpanPdf ?? (nama, _) async => '/dokumen/$nama',
    );
  }

  test('muat mengisi data kartu', () async {
    final state = buatState();

    await state.muat();

    expect(state.data?.idMember, 'M.001.1.2021');
    expect(state.galat, isNull);
  });

  test('unduhPdf membuat lalu menyimpan PDF dengan nama dari ID member',
      () async {
    KartuAnggota? kartuDibuat;
    String? namaDisimpan;
    final state = buatState(
      buatPdf: (kartu) async {
        kartuDibuat = kartu;
        return pdfPalsu;
      },
      simpanPdf: (nama, isi) async {
        namaDisimpan = nama;
        return '/dokumen/$nama';
      },
    );
    await state.muat();

    final progres = <bool>[];
    state.addListener(() => progres.add(state.membuatPdf));
    final hasil = await state.unduhPdf();

    expect(kartuDibuat?.nama, 'Budi');
    expect(namaDisimpan, 'kartu-anggota-M.001.1.2021.pdf');
    expect(hasil?.isi, pdfPalsu);
    expect(hasil?.lokasi, '/dokumen/kartu-anggota-M.001.1.2021.pdf');
    expect(progres, [true, false]);
  });

  test('unduhPdf gagal menyimpan → null, progres selesai', () async {
    final state = buatState(
      simpanPdf: (_, __) async => throw Exception('penyimpanan penuh'),
    );
    await state.muat();

    expect(await state.unduhPdf(), isNull);
    expect(state.membuatPdf, isFalse);
  });

  test('unduhPdf sebelum data dimuat tidak melakukan apa-apa', () async {
    var dipanggil = false;
    final state = buatState(buatPdf: (_) async {
      dipanggil = true;
      return pdfPalsu;
    });

    expect(await state.unduhPdf(), isNull);
    expect(dipanggil, isFalse);
  });
}
