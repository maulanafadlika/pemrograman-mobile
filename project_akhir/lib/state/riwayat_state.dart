import 'package:bank_sampah_nasabah/data/riwayat_repository.dart';
import 'package:bank_sampah_nasabah/models/mutasi_saldo.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:flutter/foundation.dart';

/// State Riwayat Saldo: halaman pertama, halaman berikutnya saat menggulir,
/// dan muat ulang (pull-to-refresh).
class RiwayatState extends ChangeNotifier {
  RiwayatState(this._repository);

  final RiwayatRepository _repository;

  List<MutasiSaldo>? _daftar;
  int _saldo = 0;
  int _total = 0;
  int _halaman = 0;
  bool _adaBerikutnya = false;
  bool _memuat = false;
  bool _memuatBerikutnya = false;
  AppException? _galat;
  AppException? _galatBerikutnya;

  /// Null sampai halaman pertama berhasil dimuat.
  List<MutasiSaldo>? get daftar => _daftar;
  int get saldo => _saldo;

  /// Jumlah seluruh transaksi (meta.total).
  int get total => _total;
  bool get adaBerikutnya => _adaBerikutnya;
  bool get memuat => _memuat;
  bool get memuatBerikutnya => _memuatBerikutnya;

  /// Galat halaman pertama / muat ulang; daftar lama tetap ada.
  AppException? get galat => _galat;

  /// Galat halaman berikutnya; ditampilkan di bawah daftar + Coba lagi.
  AppException? get galatBerikutnya => _galatBerikutnya;

  /// Muat halaman pertama, menggantikan daftar yang ada.
  Future<void> muat() async {
    if (_memuat || _memuatBerikutnya) return;
    _memuat = true;
    _galat = null;
    notifyListeners();
    try {
      final hasil = await _repository.ambilRiwayat(halaman: 1);
      _daftar = hasil.halaman.data;
      _saldo = hasil.saldo;
      _total = hasil.halaman.total;
      _halaman = hasil.halaman.halaman;
      _adaBerikutnya = hasil.halaman.adaBerikutnya;
      _galatBerikutnya = null;
    } on AppException catch (e) {
      _galat = e;
    } finally {
      _memuat = false;
      notifyListeners();
    }
  }

  /// Muat halaman berikutnya dan tambahkan ke daftar.
  Future<void> muatBerikutnya() async {
    final daftar = _daftar;
    if (daftar == null || !_adaBerikutnya || _memuat || _memuatBerikutnya) {
      return;
    }
    _memuatBerikutnya = true;
    _galatBerikutnya = null;
    notifyListeners();
    try {
      final hasil = await _repository.ambilRiwayat(halaman: _halaman + 1);
      _daftar = List.unmodifiable([...daftar, ...hasil.halaman.data]);
      _saldo = hasil.saldo;
      _total = hasil.halaman.total;
      _halaman = hasil.halaman.halaman;
      _adaBerikutnya = hasil.halaman.adaBerikutnya;
    } on AppException catch (e) {
      _galatBerikutnya = e;
    } finally {
      _memuatBerikutnya = false;
      notifyListeners();
    }
  }
}
