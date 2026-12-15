import 'package:bank_sampah_nasabah/models/kartu_anggota.dart';

/// Sumber data Kartu Anggota (GET /kartu-anggota, PRD 8.3).
///
/// Galat dilempar sebagai AppException.
abstract interface class KartuRepository {
  Future<KartuAnggota> ambilKartu();
}
