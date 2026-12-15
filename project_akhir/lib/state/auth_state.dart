import 'package:bank_sampah_nasabah/data/auth_repository.dart';
import 'package:bank_sampah_nasabah/models/nasabah.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:flutter/foundation.dart';

enum StatusAuth { memeriksa, belumMasuk, masuk }

/// State login nasabah: cek sesi (Splash), login, dan logout.
class AuthState extends ChangeNotifier {
  AuthState(this._repository);

  final AuthRepository _repository;

  StatusAuth _status = StatusAuth.memeriksa;
  Nasabah? _nasabah;
  bool _sedangMasuk = false;
  AppException? _galat;

  StatusAuth get status => _status;
  Nasabah? get nasabah => _nasabah;

  /// True selama permintaan login berjalan (tombol loading & nonaktif).
  bool get sedangMasuk => _sedangMasuk;

  /// Galat terakhir dari cek sesi atau login; null bila tidak ada.
  AppException? get galat => _galat;

  /// Menentukan tujuan awal dari Splash. Bila gagal (mis. tanpa koneksi),
  /// status tetap [StatusAuth.memeriksa] dan [galat] terisi.
  Future<void> periksaSesi() async {
    _status = StatusAuth.memeriksa;
    _galat = null;
    notifyListeners();
    try {
      _nasabah = await _repository.sesiAktif();
      _status = _nasabah == null ? StatusAuth.belumMasuk : StatusAuth.masuk;
    } on AppException catch (e) {
      _galat = e;
    }
    notifyListeners();
  }

  /// Mengembalikan true bila berhasil masuk.
  Future<bool> login({required String login, required String password}) async {
    if (_sedangMasuk) return false;
    _sedangMasuk = true;
    _galat = null;
    notifyListeners();
    try {
      _nasabah = await _repository.login(login: login, password: password);
      _status = StatusAuth.masuk;
      return true;
    } on AppException catch (e) {
      _galat = e;
      return false;
    } finally {
      _sedangMasuk = false;
      notifyListeners();
    }
  }

  /// Sesi lokal tetap dihapus walaupun permintaan ke server gagal.
  Future<void> logout() async {
    try {
      await _repository.logout();
    } finally {
      _nasabah = null;
      _status = StatusAuth.belumMasuk;
      _galat = null;
      notifyListeners();
    }
  }

  /// Dipanggil saat pengguna mengubah isian agar pesan galat lama hilang.
  void hapusGalat() {
    if (_galat == null) return;
    _galat = null;
    notifyListeners();
  }
}
