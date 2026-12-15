import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/dummy_auth_repository.dart';
import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/services/pemilih_foto.dart';
import 'package:flutter/services.dart';

/// Data contoh Profil (mockup Figma S-10) selama API belum tersedia.
class DummyProfilRepository implements ProfilRepository {
  DummyProfilRepository({this.jeda = const Duration(milliseconds: 600)});

  final Duration jeda;

  /// Password "di server"; awalnya sama dengan akun contoh login. Login
  /// contoh tetap memakai password awal.
  String _password = DummyAuthRepository.password;

  /// Foto "di server" selama aplikasi berjalan (awalnya belum ada).
  String? _fotoUrl;

  /// Alamat contoh foto yang diunggah; gambar sebenarnya ditampilkan dari
  /// isi berkas yang dipilih (FotoProfilState).
  static const String contohFotoUrl =
      'https://contoh.id/storage/photos/budi.jpg';

  static const Map<String, dynamic> contohJson = {
    'data': {
      'nama': 'Budi Santoso',
      'id_member': 'M.001.1.2021',
      'kategori': 'UMUM',
      'email': 'budi@contoh.id',
      'no_telp': '0812-3456-7890',
      'alamat': 'Jl. Melati No. 10, RT 02/RW 05',
      'foto_url': null,
    },
  };

  @override
  Future<Profil> ambilProfil() async {
    await Future<void>.delayed(jeda);
    return Profil.fromJson(objekDari(contohJson['data'])).denganFoto(_fotoUrl);
  }

  @override
  Future<String?> unggahFoto(FotoDipilih foto) async {
    await Future<void>.delayed(jeda);
    return _fotoUrl = contohFotoUrl;
  }

  @override
  Future<void> hapusFoto() async {
    await Future<void>.delayed(jeda);
    _fotoUrl = null;
  }

  @override
  Future<void> gantiPassword({
    required String passwordLama,
    required String passwordBaru,
    required String konfirmasi,
  }) async {
    await Future<void>.delayed(jeda);
    if (passwordLama != _password) {
      throw const AppException(
        JenisGalat.validasi,
        AppStrings.galatPasswordLama,
        galatField: {'password_lama': AppStrings.galatPasswordLama},
      );
    }
    _password = passwordBaru;
  }

  /// Salinan manual book nasabah dari web (`Manual Book Bank Sampah -
  /// Nasabah.pdf`). Setelah API ada, PDF diambil dari GET /manual-book.
  static const String asetManualBook = 'assets/docs/manual-book-nasabah.pdf';

  @override
  Future<Uint8List> unduhManualBook() async {
    await Future<void>.delayed(jeda);
    final data = await rootBundle.load(asetManualBook);
    return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  }
}
