import 'package:bank_sampah_nasabah/data/pencairan_repository.dart';
import 'package:bank_sampah_nasabah/models/pencairan.dart';

/// Data contoh Pencairan Dana (mockup Figma S-06) selama API belum tersedia.
class DummyPencairanRepository implements PencairanRepository {
  DummyPencairanRepository({this.jeda = const Duration(milliseconds: 600)});

  final Duration jeda;

  static const Map<String, dynamic> contohJson = {
    'saldo': 543802,
    'data': [
      {
        'id': 40,
        'tanggal': '2026-10-07T15:40:00+07:00',
        'status': {'kode': 2, 'label': 'Disetujui'},
        'metode': 'tunai',
        'nominal': 98140,
      },
      {
        'id': 33,
        'tanggal': '2026-08-18T10:05:00+07:00',
        'status': {'kode': 2, 'label': 'Disetujui'},
        'metode': 'transfer',
        'nominal': 150000,
      },
      {
        'id': 27,
        'tanggal': '2026-07-12T11:20:00+07:00',
        'status': {'kode': 4, 'label': 'Ditolak'},
        'metode': 'tunai',
        'nominal': 200000,
      },
    ],
    'meta': {'current_page': 1, 'last_page': 1, 'per_page': 15, 'total': 3},
  };

  @override
  Future<RiwayatPencairan> ambilPencairan({required int halaman}) async {
    await Future<void>.delayed(jeda);
    return RiwayatPencairan.fromJson(contohJson);
  }
}
