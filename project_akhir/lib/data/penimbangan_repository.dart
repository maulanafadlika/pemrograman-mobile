import 'package:bank_sampah_nasabah/models/halaman.dart';
import 'package:bank_sampah_nasabah/models/penimbangan.dart';

/// Sumber data Transaksi Penimbangan (GET /transaksi?page=, PRD 8.3).
///
/// Galat dilempar sebagai AppException.
abstract interface class PenimbanganRepository {
  /// [halaman] mulai 1; 15 data per halaman.
  Future<Halaman<Penimbangan>> ambilPenimbangan({required int halaman});
}
