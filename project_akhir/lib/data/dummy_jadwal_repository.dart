import 'package:bank_sampah_nasabah/data/jadwal_repository.dart';
import 'package:bank_sampah_nasabah/models/jadwal.dart';

/// Data contoh Jadwal (mockup Figma S-07) selama API belum tersedia.
class DummyJadwalRepository implements JadwalRepository {
  DummyJadwalRepository({this.jeda = const Duration(milliseconds: 600)});

  final Duration jeda;

  static const Map<String, dynamic> contohJson = {
    'data': [
      {
        'jenis': 'angkut',
        'tanggal': '2026-11-09',
        'hari': 'Senin',
        'status': 'hari_ini',
        'catatan': 'Petugas datang pukul 08.00–10.00',
      },
      {
        'jenis': 'angkut',
        'tanggal': '2026-11-12',
        'hari': 'Kamis',
        'status': 'akan_datang',
        'catatan': 'Siapkan sampah terpilah sebelum pukul 08.00',
      },
      {
        'jenis': 'angkut',
        'tanggal': '2026-11-05',
        'hari': 'Kamis',
        'status': 'selesai',
        'catatan': null,
      },
      {
        'jenis': 'konversi',
        'tanggal': '2026-11-21',
        'hari': 'Sabtu',
        'status': 'akan_datang',
        'catatan': 'Pengambilan logam mulia di kantor bank sampah',
      },
    ],
  };

  @override
  Future<JadwalUmum> ambilJadwal() async {
    await Future<void>.delayed(jeda);
    return JadwalUmum.fromJson(contohJson);
  }
}
