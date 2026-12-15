import 'package:bank_sampah_nasabah/models/riwayat_saldo.dart';

/// Sumber data Riwayat Saldo (GET /riwayat?page=, PRD 8.3).
///
/// Galat dilempar sebagai AppException.
abstract interface class RiwayatRepository {
  /// [halaman] mulai 1; 15 data per halaman.
  Future<RiwayatSaldo> ambilRiwayat({required int halaman});
}
