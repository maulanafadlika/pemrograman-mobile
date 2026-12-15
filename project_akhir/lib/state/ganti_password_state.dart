import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:flutter/foundation.dart';

/// State Ganti Password (S-11): validasi lokal (PRD 7.2) lalu simpan.
class GantiPasswordState extends ChangeNotifier {
  GantiPasswordState(this._repository);

  /// Sama dengan validasi web (`min:5`).
  static const int panjangMinimal = 5;

  final ProfilRepository _repository;

  bool _menyimpan = false;
  AppException? _galat;

  bool get menyimpan => _menyimpan;

  /// Galat terakhir dari server; 422 per field di `galatField`.
  AppException? get galat => _galat;

  static String? wajibDiisi(String? nilai) =>
      (nilai == null || nilai.isEmpty) ? AppStrings.wajibDiisi : null;

  static String? validasiPasswordBaru(String? nilai) {
    if (nilai == null || nilai.isEmpty) return AppStrings.wajibDiisi;
    if (nilai.length < panjangMinimal) return AppStrings.galatMinimalPassword;
    return null;
  }

  static String? validasiKonfirmasi(String? nilai, String passwordBaru) {
    if (nilai == null || nilai.isEmpty) return AppStrings.wajibDiisi;
    if (nilai != passwordBaru) return AppStrings.galatKonfirmasiPassword;
    return null;
  }

  /// True bila berhasil; bila gagal, [galat] terisi.
  Future<bool> simpan({
    required String passwordLama,
    required String passwordBaru,
    required String konfirmasi,
  }) async {
    if (_menyimpan) return false;
    _menyimpan = true;
    _galat = null;
    notifyListeners();
    try {
      await _repository.gantiPassword(
        passwordLama: passwordLama,
        passwordBaru: passwordBaru,
        konfirmasi: konfirmasi,
      );
      return true;
    } on AppException catch (e) {
      _galat = e;
      return false;
    } finally {
      _menyimpan = false;
      notifyListeners();
    }
  }

  /// Galat server hilang saat nasabah mengubah isian.
  void hapusGalat() {
    if (_galat == null) return;
    _galat = null;
    notifyListeners();
  }
}
