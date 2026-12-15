import 'dart:typed_data';

import 'package:bank_sampah_nasabah/models/profil.dart';

/// Sumber data Profil (PRD 8.3): GET /profil dan GET /manual-book.
///
/// Galat dilempar sebagai AppException.
abstract interface class ProfilRepository {
  Future<Profil> ambilProfil();

  /// Isi PDF manual book nasabah.
  Future<Uint8List> unduhManualBook();
}
