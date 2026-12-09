import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/auth_repository.dart';
import 'package:bank_sampah_nasabah/models/nasabah.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';

/// Data contoh dari PRD 8.4 selama API Laravel belum tersedia.
///
/// Akun nasabah: `budi@contoh.id` atau `M.001.1.2021`, password `rahasia`.
/// Akun admin `admin@contoh.id` (password sama) untuk menguji penolakan
/// akun non-nasabah. Sesi hanya disimpan di memori, jadi hilang saat
/// aplikasi ditutup; sesi permanen datang bersama ApiAuthRepository.
class DummyAuthRepository implements AuthRepository {
  DummyAuthRepository({this.jeda = const Duration(milliseconds: 600)});

  /// Jeda buatan agar indikator loading terlihat seperti memanggil API.
  final Duration jeda;

  static const String emailNasabah = 'budi@contoh.id';
  static const String emailAdmin = 'admin@contoh.id';
  static const String password = 'rahasia';
  static const Nasabah nasabah = Nasabah(
    nama: 'Budi',
    idMember: 'M.001.1.2021',
  );

  Nasabah? _sesi;

  @override
  Future<Nasabah> login({
    required String login,
    required String password,
  }) async {
    await Future<void>.delayed(jeda);
    final identitas = login.trim();
    final passwordBenar = password == DummyAuthRepository.password;

    if (passwordBenar && identitas.toLowerCase() == emailAdmin) {
      throw const AppException(
        JenisGalat.aksesDitolak,
        AppStrings.galatBukanNasabah,
      );
    }

    final cocok = identitas.toLowerCase() == emailNasabah ||
        identitas.toUpperCase() == nasabah.idMember;
    if (!cocok || !passwordBenar) {
      throw const AppException(
        JenisGalat.validasi,
        AppStrings.galatKredensialSalah,
        galatField: {'login': AppStrings.galatKredensialSalah},
      );
    }

    return _sesi = nasabah;
  }

  @override
  Future<Nasabah?> sesiAktif() async {
    await Future<void>.delayed(jeda);
    return _sesi;
  }

  @override
  Future<void> logout() async {
    await Future<void>.delayed(jeda);
    _sesi = null;
  }
}
