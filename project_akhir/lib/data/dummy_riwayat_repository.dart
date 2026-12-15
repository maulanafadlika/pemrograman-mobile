import 'package:bank_sampah_nasabah/data/riwayat_repository.dart';
import 'package:bank_sampah_nasabah/models/riwayat_saldo.dart';

/// Data contoh Riwayat Saldo selama API Laravel belum tersedia: 24 mutasi
/// (2 halaman). Enam teratas sama dengan mockup Figma S-08; sisanya dibuat
/// mundur dengan saldo berjalan yang tetap konsisten. Penghitungan di sini
/// hanya meniru backend; aplikasi sendiri tidak menghitung saldo.
class DummyRiwayatRepository implements RiwayatRepository {
  DummyRiwayatRepository({this.jeda = const Duration(milliseconds: 600)});

  final Duration jeda;

  static const int saldo = 543802;
  static const int perHalaman = 15;

  /// (tanggal, jenis, arah, jumlah, deskripsi), terbaru dulu.
  static const List<(String, String, String, int, String)> _figma = [
    (
      '2026-11-02T09:15',
      'penimbangan',
      'masuk',
      25000,
      'Setoran sampah 4,5 kg'
    ),
    ('2026-10-20T10:12', 'konversi', 'keluar', 251000, 'Konversi Emas 0,2 g'),
    ('2026-10-07T15:40', 'pencairan', 'keluar', 98140, 'Pencairan tunai'),
    ('2026-10-05T08:30', 'jasa_angkut', 'masuk', 5000, 'Fee jasa angkut'),
    ('2026-10-01T12:00', 'bagi_hasil', 'masuk', 12500, 'Bagi hasil pengurus'),
    ('2026-09-28T14:05', 'penyesuaian', 'masuk', 2000, 'Koreksi penimbangan'),
  ];

  static final List<Map<String, dynamic>> semua = _buat();

  static List<Map<String, dynamic>> _buat() {
    final baris = [..._figma];
    var tanggal = DateTime.utc(2026, 9, 28, 9);
    for (var i = 0; i < 18; i++) {
      tanggal = tanggal.subtract(const Duration(days: 4));
      final jam = tanggal.toIso8601String().substring(0, 16);
      baris.add(i % 3 == 2
          ? (jam, 'jasa_angkut', 'masuk', 3000, 'Fee jasa angkut')
          : (
              jam,
              'penimbangan',
              'masuk',
              18000 + i * 1500,
              'Setoran sampah ${3 + i % 4},5 kg'
            ));
    }
    var berjalan = saldo;
    return [
      for (final (tgl, jenis, arah, jumlah, deskripsi) in baris)
        () {
          final json = {
            'tanggal': '$tgl:00+07:00',
            'jenis': jenis,
            'arah': arah,
            'jumlah': jumlah,
            'saldo_berjalan': berjalan,
            'deskripsi': deskripsi,
          };
          berjalan += arah == 'masuk' ? -jumlah : jumlah;
          return json;
        }(),
    ];
  }

  @override
  Future<RiwayatSaldo> ambilRiwayat({required int halaman}) async {
    await Future<void>.delayed(jeda);
    final awal = (halaman - 1) * perHalaman;
    final terakhir = (semua.length / perHalaman).ceil();
    return RiwayatSaldo.fromJson({
      'saldo': saldo,
      'data': semua.skip(awal).take(perHalaman).toList(),
      'meta': {
        'current_page': halaman,
        'last_page': terakhir,
        'per_page': perHalaman,
        'total': semua.length,
      },
    });
  }
}
