import 'package:flutter/foundation.dart';

/// Jenis galat yang perlu dibedakan perilakunya oleh aplikasi (PRD 8.2).
enum JenisGalat {
  /// 401: token tidak berlaku → logout otomatis ke Login.
  tidakTerautentikasi,

  /// 403: akun bukan nasabah.
  aksesDitolak,

  /// 422: validasi gagal → pesan per field di [AppException.galatField].
  validasi,

  /// 429: terlalu banyak percobaan.
  terlaluBanyakPercobaan,

  /// 5xx: galat server.
  server,

  /// Tidak ada koneksi atau timeout.
  jaringan,
}

/// Satu-satunya jenis galat yang dilempar repository ke lapisan state.
@immutable
class AppException implements Exception {
  const AppException(
    this.jenis,
    this.pesan, {
    this.galatField = const {},
  });

  final JenisGalat jenis;

  /// Pesan umum untuk ditampilkan ke pengguna.
  final String pesan;

  /// Pesan galat per field (kunci = nama field API), untuk HTTP 422.
  final Map<String, String> galatField;

  @override
  String toString() => 'AppException(${jenis.name}): $pesan';
}
