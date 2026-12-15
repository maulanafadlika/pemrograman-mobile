import 'package:bank_sampah_nasabah/data/dummy_riwayat_repository.dart';
import 'package:bank_sampah_nasabah/models/riwayat_saldo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('RiwayatSaldo.fromJson membaca saldo, data, dan meta', () {
    final riwayat = RiwayatSaldo.fromJson(const {
      'saldo': 543802,
      'data': [
        {'jenis': 'pencairan', 'arah': 'keluar', 'jumlah': 98140},
      ],
      'meta': {'current_page': 1, 'last_page': 2, 'per_page': 15, 'total': 24},
    });

    expect(riwayat.saldo, 543802);
    expect(riwayat.halaman.data.single.jumlah, 98140);
    expect(riwayat.halaman.halaman, 1);
    expect(riwayat.halaman.halamanTerakhir, 2);
    expect(riwayat.halaman.total, 24);
    expect(riwayat.halaman.adaBerikutnya, isTrue);
  });

  test('meta hilang: satu halaman tanpa halaman berikutnya', () {
    final riwayat = RiwayatSaldo.fromJson(const {'data': []});

    expect(riwayat.halaman.halaman, 1);
    expect(riwayat.halaman.adaBerikutnya, isFalse);
    expect(riwayat.halaman.data, isEmpty);
  });

  group('DummyRiwayatRepository', () {
    final repo = DummyRiwayatRepository(jeda: Duration.zero);

    test('24 mutasi dalam 2 halaman (15 + 9)', () async {
      final satu = await repo.ambilRiwayat(halaman: 1);
      final dua = await repo.ambilRiwayat(halaman: 2);

      expect(satu.halaman.data, hasLength(15));
      expect(satu.halaman.adaBerikutnya, isTrue);
      expect(dua.halaman.data, hasLength(9));
      expect(dua.halaman.adaBerikutnya, isFalse);
      expect(satu.halaman.total, 24);
    });

    test('saldo berjalan konsisten dengan jumlah tiap mutasi', () {
      final semua =
          RiwayatSaldo.fromJson({'data': DummyRiwayatRepository.semua})
              .halaman
              .data;

      expect(semua.first.saldoBerjalan, DummyRiwayatRepository.saldo);
      for (var i = 0; i < semua.length - 1; i++) {
        final m = semua[i];
        final sebelum = m.saldoBerjalan - (m.masuk ? m.jumlah : -m.jumlah);
        expect(semua[i + 1].saldoBerjalan, sebelum, reason: 'baris $i');
      }
    });
  });
}
