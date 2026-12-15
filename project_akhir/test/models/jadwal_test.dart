import 'package:bank_sampah_nasabah/data/dummy_jadwal_repository.dart';
import 'package:bank_sampah_nasabah/models/jadwal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('JadwalUmum.fromJson membaca slot angkut dan konversi', () {
    final jadwal = JadwalUmum.fromJson(DummyJadwalRepository.contohJson);

    final angkut = jadwal.angkut!;
    expect(angkut.tanggal, DateTime.utc(2026, 11, 12));
    expect(angkut.hari, 'Kamis');
    expect(angkut.status, StatusJadwal.akanDatang);
    expect(angkut.catatan, 'Siapkan sampah terpilah sebelum pukul 08.00');
    expect(jadwal.konversi!.tanggal, DateTime.utc(2026, 11, 21));
  });

  test('slot null / bukan objek → jadwal belum tersedia', () {
    final jadwal = JadwalUmum.fromJson(const {
      'data': {
        'angkut': null,
        'konversi': 'x',
      },
    });
    expect(jadwal.angkut, isNull);
    expect(jadwal.konversi, isNull);
  });

  test('data hilang → dua slot kosong', () {
    final jadwal = JadwalUmum.fromJson(const {});
    expect(jadwal.angkut, isNull);
    expect(jadwal.konversi, isNull);
  });
}
