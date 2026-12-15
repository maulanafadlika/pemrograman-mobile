import 'package:bank_sampah_nasabah/models/konversi.dart';

/// Sumber data Konversi (GET /konversi?page=, PRD 8.3).
///
/// Galat dilempar sebagai AppException.
abstract interface class KonversiRepository {
  /// [halaman] mulai 1; 15 data per halaman.
  Future<RiwayatKonversi> ambilKonversi({required int halaman});
}
