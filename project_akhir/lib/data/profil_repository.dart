import 'dart:typed_data';

import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:bank_sampah_nasabah/services/pemilih_foto.dart';

/// Sumber data Profil (PRD 8.3): GET /profil, POST & DELETE /profil/foto,
/// PUT /profil/password, dan GET /manual-book.
///
/// Galat dilempar sebagai AppException.
abstract interface class ProfilRepository {
  Future<Profil> ambilProfil();

  /// Unggah foto (multipart, field `foto`); mengembalikan `foto_url` baru.
  /// Galat validasi server (422) ada di `galatField['foto']`.
  Future<String?> unggahFoto(FotoDipilih foto);

  /// Hapus foto; foto kembali ke default.
  Future<void> hapusFoto();

  /// Ganti password. Galat 422 per field di `galatField`: `password_lama`,
  /// `password`, `password_confirmation`.
  Future<void> gantiPassword({
    required String passwordLama,
    required String passwordBaru,
    required String konfirmasi,
  });

  /// Isi PDF manual book nasabah.
  Future<Uint8List> unduhManualBook();
}
