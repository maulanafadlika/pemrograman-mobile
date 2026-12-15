import 'package:bank_sampah_nasabah/data/riwayat_repository.dart';
import 'package:bank_sampah_nasabah/models/riwayat_saldo.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';

/// Repository Riwayat untuk test: setiap panggilan mengambil elemen
/// berikutnya dari [hasil]; AppException dilempar. Nomor halaman yang
/// diminta dicatat di [halamanDiminta].
class RiwayatRepositoryPalsu implements RiwayatRepository {
  RiwayatRepositoryPalsu(this.hasil);

  final List<Object> hasil;
  final List<int> halamanDiminta = [];

  @override
  Future<RiwayatSaldo> ambilRiwayat({required int halaman}) async {
    final i = halamanDiminta.length < hasil.length
        ? halamanDiminta.length
        : hasil.length - 1;
    halamanDiminta.add(halaman);
    final berikut = hasil[i];
    if (berikut is AppException) throw berikut;
    return berikut as RiwayatSaldo;
  }
}

/// Satu halaman berisi [jumlah] mutasi penimbangan.
RiwayatSaldo halamanContoh({
  required int halaman,
  required int halamanTerakhir,
  int jumlah = 15,
  int total = 24,
}) {
  return RiwayatSaldo.fromJson({
    'saldo': 543802,
    'data': [
      for (var i = 0; i < jumlah; i++)
        {
          'tanggal': '2026-11-02T09:15:00+07:00',
          'jenis': 'penimbangan',
          'arah': 'masuk',
          'jumlah': 1000 * (halaman * 100 + i),
          'saldo_berjalan': 543802,
          'deskripsi': 'Item $halaman-$i',
        },
    ],
    'meta': {
      'current_page': halaman,
      'last_page': halamanTerakhir,
      'per_page': 15,
      'total': total,
    },
  });
}
