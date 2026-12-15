import 'package:bank_sampah_nasabah/data/jadwal_repository.dart';
import 'package:bank_sampah_nasabah/models/jadwal.dart';

/// Data contoh Jadwal selama API belum tersedia. Seperti web: satu jadwal
/// angkut aktif dan satu jadwal konversi.
class DummyJadwalRepository implements JadwalRepository {
  DummyJadwalRepository({this.jeda = const Duration(milliseconds: 600)});

  final Duration jeda;

  static const Map<String, dynamic> contohJson = {
    'data': {
      'angkut': {
        'tanggal': '2026-11-12',
        'hari': 'Kamis',
        'status': 'akan_datang',
        'catatan': 'Siapkan sampah terpilah sebelum pukul 08.00',
      },
      'konversi': {
        'tanggal': '2026-11-21',
        'hari': 'Sabtu',
        'status': 'akan_datang',
        'catatan': 'Pengambilan logam mulia di kantor bank sampah',
      },
    },
  };

  @override
  Future<JadwalUmum> ambilJadwal() async {
    await Future<void>.delayed(jeda);
    return JadwalUmum.fromJson(contohJson);
  }
}
