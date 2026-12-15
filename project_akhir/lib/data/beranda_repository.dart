import 'package:bank_sampah_nasabah/models/dashboard.dart';

/// Sumber data Beranda (GET /dashboard, PRD 8.4).
///
/// Galat dilempar sebagai AppException.
abstract interface class BerandaRepository {
  Future<Dashboard> ambilDashboard();
}
