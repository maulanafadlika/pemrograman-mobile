import 'package:bank_sampah_nasabah/data/dummy_penimbangan_repository.dart';
import 'package:bank_sampah_nasabah/models/halaman.dart';
import 'package:bank_sampah_nasabah/models/penimbangan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Penimbangan.fromJson membaca contoh PRD 8.4', () {
    final halaman = Halaman.fromJson(
      DummyPenimbanganRepository.contohJson,
      Penimbangan.fromJson,
    );
    final p = halaman.data.first;

    expect(halaman.data, hasLength(4));
    expect(p.id, 88);
    expect(p.sumber, 'transaction');
    expect(p.tanggal, DateTime.utc(2026, 11, 2, 9, 15));
    expect(p.status.kode, 2);
    expect(p.status.label, 'Selesai');
    expect(p.totalDiterima, 25000);
    expect(p.totalSampah, 30000);
    expect(p.jasaAngkut, 3000);
    expect(p.residuKebijakan, 2000);
    expect(p.items, hasLength(3));
    final item = p.items.first;
    expect(item.kategori, 'Botol PET');
    expect(item.jumlah, 2.5);
    expect(item.satuan, 'kg');
    expect(item.harga, 4000);
    expect(item.subtotal, 10000);
  });

  test('jasa_angkut null (kategori PT) tetap null; field hilang aman', () {
    final p = Penimbangan.fromJson(const {
      'jasa_angkut': null,
      'items': [
        {'jumlah': '1.25'},
      ],
    });

    expect(p.jasaAngkut, isNull);
    expect(p.tanggal, isNull);
    expect(p.status.label, '');
    expect(p.totalDiterima, 0);
    expect(p.items.single.jumlah, 1.25);
    expect(p.items.single.satuan, 'kg');
    expect(p.items.single.kategori, '');
  });

  test('jasa_angkut 0 tetap ditampilkan sebagai 0', () {
    expect(Penimbangan.fromJson(const {'jasa_angkut': 0}).jasaAngkut, 0);
  });
}
