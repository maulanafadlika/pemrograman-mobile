import 'package:bank_sampah_nasabah/models/jadwal.dart';

/// Sumber data Jadwal umum (GET /jadwal, PRD 8.3).
///
/// Galat dilempar sebagai AppException.
abstract interface class JadwalRepository {
  Future<JadwalUmum> ambilJadwal();
}
