import 'package:bank_sampah_nasabah/models/pencairan.dart';

/// Sumber data Pencairan Dana (GET /pencairan?page=, PRD 8.3).
///
/// Galat dilempar sebagai AppException.
abstract interface class PencairanRepository {
  /// [halaman] mulai 1; 15 data per halaman.
  Future<RiwayatPencairan> ambilPencairan({required int halaman});
}
