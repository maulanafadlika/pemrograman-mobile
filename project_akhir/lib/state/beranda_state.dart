import 'package:bank_sampah_nasabah/data/beranda_repository.dart';
import 'package:bank_sampah_nasabah/models/dashboard.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:flutter/foundation.dart';

/// State Beranda: data /dashboard dan pilihan sembunyikan saldo.
///
/// Dibuat sekali per sesi di layar utama, jadi pilihan sembunyikan saldo
/// diingat selama aplikasi terbuka (PRD S-03).
class BerandaState extends ChangeNotifier {
  BerandaState(this._repository);

  final BerandaRepository _repository;

  Dashboard? _data;
  bool _memuat = false;
  AppException? _galat;
  bool _saldoTersembunyi = false;

  /// Null sampai pemuatan pertama berhasil.
  Dashboard? get data => _data;
  bool get memuat => _memuat;

  /// Galat pemuatan terakhir; data lama (bila ada) tetap ditampilkan.
  AppException? get galat => _galat;
  bool get saldoTersembunyi => _saldoTersembunyi;

  /// Muat atau muat ulang (pull-to-refresh, Coba lagi).
  Future<void> muat() async {
    if (_memuat) return;
    _memuat = true;
    _galat = null;
    notifyListeners();
    try {
      _data = await _repository.ambilDashboard();
    } on AppException catch (e) {
      _galat = e;
    } finally {
      _memuat = false;
      notifyListeners();
    }
  }

  void alihkanSaldo() {
    _saldoTersembunyi = !_saldoTersembunyi;
    notifyListeners();
  }
}
