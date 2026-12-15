import 'package:bank_sampah_nasabah/data/penimbangan_repository.dart';
import 'package:bank_sampah_nasabah/models/halaman.dart';
import 'package:bank_sampah_nasabah/models/penimbangan.dart';

Map<String, dynamic> _item(String kategori, num jumlah, int harga) => {
      'kategori': kategori,
      'jumlah': jumlah,
      'satuan': 'kg',
      'harga': harga,
      'subtotal': (jumlah * harga).round(),
    };

/// Data contoh Transaksi Penimbangan (mockup Figma S-05) selama API belum
/// tersedia.
class DummyPenimbanganRepository implements PenimbanganRepository {
  DummyPenimbanganRepository({this.jeda = const Duration(milliseconds: 600)});

  final Duration jeda;

  static final Map<String, dynamic> contohJson = {
    'data': [
      {
        'id': 88,
        'sumber': 'transaction',
        'tanggal': '2026-11-02T09:15:00+07:00',
        'status': {'kode': 2, 'label': 'Selesai'},
        'total_diterima': 25000,
        'items': [
          _item('Botol PET', 2.5, 4000),
          _item('Kardus', 1.5, 4000),
          _item('Besi', 0.5, 28000),
        ],
        'total_sampah': 30000,
        'jasa_angkut': 3000,
        'residu_kebijakan': 2000,
      },
      {
        'id': 85,
        'sumber': 'transaction',
        'tanggal': '2026-10-24T10:05:00+07:00',
        'status': {'kode': 1, 'label': 'Menunggu'},
        'total_diterima': 18200,
        'items': [_item('Kardus', 2, 4000), _item('Botol PET', 3, 4000)],
        'total_sampah': 20000,
        'jasa_angkut': 1000,
        'residu_kebijakan': 800,
      },
      {
        'id': 81,
        'sumber': 'transaction',
        'tanggal': '2026-10-17T08:40:00+07:00',
        'status': {'kode': 0, 'label': 'Proses'},
        'total_diterima': 9600,
        'items': [_item('Besi', 0.4, 28000)],
        'total_sampah': 11200,
        'jasa_angkut': 1000,
        'residu_kebijakan': 600,
      },
      {
        'id': 76,
        'sumber': 'manages',
        'tanggal': '2026-10-01T13:20:00+07:00',
        'status': {'kode': 4, 'label': 'Bagi Hasil Pengurus'},
        'total_diterima': 12500,
        'items': [_item('Kertas Campur', 6, 2500)],
        'total_sampah': 15000,
        'jasa_angkut': 1500,
        'residu_kebijakan': 1000,
      },
    ],
    'meta': {'current_page': 1, 'last_page': 1, 'per_page': 15, 'total': 4},
  };

  @override
  Future<Halaman<Penimbangan>> ambilPenimbangan({required int halaman}) async {
    await Future<void>.delayed(jeda);
    return Halaman.fromJson(contohJson, Penimbangan.fromJson);
  }
}
