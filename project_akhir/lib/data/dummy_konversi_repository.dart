import 'package:bank_sampah_nasabah/data/konversi_repository.dart';
import 'package:bank_sampah_nasabah/models/konversi.dart';

/// Data contoh Konversi (mockup Figma S-04) selama API belum tersedia.
class DummyKonversiRepository implements KonversiRepository {
  DummyKonversiRepository({this.jeda = const Duration(milliseconds: 600)});

  final Duration jeda;

  static const Map<String, dynamic> contohJson = {
    'saldo': 543802,
    'ada_menunggu': true,
    'data': [
      {
        'id': 21,
        'tanggal': '2026-10-20T10:12:00+07:00',
        'status': {'kode': 1, 'label': 'Menunggu Persetujuan'},
        'nominal': 251000,
      },
      {
        'id': 18,
        'tanggal': '2026-08-14T09:30:00+07:00',
        'status': {'kode': 3, 'label': 'Sudah Diterima'},
        'nominal': 126500,
      },
      {
        'id': 15,
        'tanggal': '2026-07-30T11:45:00+07:00',
        'status': {'kode': 2, 'label': 'Disetujui'},
        'nominal': 68500,
      },
      {
        'id': 12,
        'tanggal': '2026-07-02T13:10:00+07:00',
        'status': {'kode': 4, 'label': 'Ditolak'},
        'nominal': 68500,
      },
    ],
    'meta': {'current_page': 1, 'last_page': 1, 'per_page': 15, 'total': 4},
  };

  @override
  Future<RiwayatKonversi> ambilKonversi({required int halaman}) async {
    await Future<void>.delayed(jeda);
    return RiwayatKonversi.fromJson(contohJson);
  }
}
