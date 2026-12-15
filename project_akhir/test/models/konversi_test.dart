import 'package:bank_sampah_nasabah/data/dummy_konversi_repository.dart';
import 'package:bank_sampah_nasabah/models/konversi.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('RiwayatKonversi.fromJson membaca contoh PRD 8.4', () {
    final riwayat =
        RiwayatKonversi.fromJson(DummyKonversiRepository.contohJson);

    expect(riwayat.saldo, 543802);
    expect(riwayat.adaMenunggu, isTrue);
    expect(riwayat.halaman.data, hasLength(4));
    expect(riwayat.halaman.total, 4);

    final pertama = riwayat.halaman.data.first;
    expect(pertama.id, 21);
    expect(pertama.status.kode, 1);
    expect(pertama.status.label, 'Menunggu Persetujuan');
    expect(pertama.nominal, 251000);
    expect(pertama.tanggal, DateTime.utc(2026, 10, 20, 10, 12));
  });

  test('field hilang tidak crash', () {
    final riwayat = RiwayatKonversi.fromJson(const {
      'ada_menunggu': 'ya', // bukan bool → dianggap tidak ada
      'data': [<String, dynamic>{}],
    });

    expect(riwayat.saldo, 0);
    expect(riwayat.adaMenunggu, isFalse);
    final konversi = riwayat.halaman.data.single;
    expect(konversi.status.kode, 0);
    expect(konversi.status.label, '');
    expect(konversi.tanggal, isNull);
  });
}
