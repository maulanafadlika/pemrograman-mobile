import 'package:bank_sampah_nasabah/models/nasabah.dart';

/// Autentikasi nasabah. Implementasi: DummyAuthRepository sekarang,
/// ApiAuthRepository nanti (tanpa mengubah UI).
///
/// Semua method melempar AppException bila gagal.
abstract interface class AuthRepository {
  /// Masuk dengan email atau ID member (field API: `login`) dan password.
  Future<Nasabah> login({required String login, required String password});

  /// Nasabah dari sesi tersimpan, atau null bila belum login
  /// atau token sudah tidak berlaku.
  Future<Nasabah?> sesiAktif();

  /// Keluar dan hapus sesi.
  Future<void> logout();
}
