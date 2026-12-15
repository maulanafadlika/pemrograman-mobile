import 'package:bank_sampah_nasabah/data/beranda_repository.dart';
import 'package:bank_sampah_nasabah/models/dashboard.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';

/// Repository Beranda untuk test: mengembalikan [hasil] berurutan; elemen
/// AppException dilempar. Elemen terakhir dipakai terus bila sudah habis.
class BerandaRepositoryPalsu implements BerandaRepository {
  BerandaRepositoryPalsu(this.hasil);

  final List<Object> hasil;
  int dipanggil = 0;

  @override
  Future<Dashboard> ambilDashboard() async {
    final i = dipanggil < hasil.length ? dipanggil : hasil.length - 1;
    dipanggil++;
    final berikut = hasil[i];
    if (berikut is AppException) throw berikut;
    return berikut as Dashboard;
  }
}

const AppException galatJaringan =
    AppException(JenisGalat.jaringan, 'Tidak ada koneksi internet.');
