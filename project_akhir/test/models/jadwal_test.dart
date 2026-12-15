import 'package:bank_sampah_nasabah/data/dummy_jadwal_repository.dart';
import 'package:bank_sampah_nasabah/models/jadwal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('JadwalUmum.fromJson mengelompokkan per jenis', () {
    final jadwal = JadwalUmum.fromJson(DummyJadwalRepository.contohJson);

    expect(jadwal.angkut, hasLength(3));
    expect(jadwal.konversi, hasLength(1));
    final pertama = jadwal.angkut.first;
    expect(pertama.jenis, JenisJadwal.angkut);
    expect(pertama.status, StatusJadwal.hariIni);
    expect(pertama.hari, 'Senin');
    expect(pertama.tanggal, DateTime.utc(2026, 11, 9));
    expect(pertama.catatan, 'Petugas datang pukul 08.00–10.00');
    expect(jadwal.angkut[2].catatan, isNull);
    expect(jadwal.konversi.single.jenis, JenisJadwal.konversi);
  });

  test('jenis: tanpa jenis = angkut, tak dikenal = lainnya (tidak tampil)', () {
    expect(JenisJadwal.dariKode(null), JenisJadwal.angkut);
    expect(JenisJadwal.dariKode('rapat'), JenisJadwal.lainnya);
    final jadwal = JadwalUmum.fromJson(const {
      'data': [
        {'jenis': 'rapat', 'status': 'akan_datang'},
      ],
    });
    expect(jadwal.angkut, isEmpty);
    expect(jadwal.konversi, isEmpty);
  });

  test('data bukan daftar → dua seksi kosong', () {
    final jadwal = JadwalUmum.fromJson(const {'data': 'x'});
    expect(jadwal.angkut, isEmpty);
    expect(jadwal.konversi, isEmpty);
  });
}
