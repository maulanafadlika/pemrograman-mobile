import 'package:bank_sampah_nasabah/models/halaman.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:flutter/foundation.dart';

/// State daftar berhalaman (15 per halaman): halaman pertama, halaman
/// berikutnya saat menggulir, dan muat ulang (pull-to-refresh).
///
/// [R] = respons satu halaman (bisa membawa data tambahan seperti saldo),
/// [T] = item daftar.
class DaftarBerhalamanState<R, T> extends ChangeNotifier {
  DaftarBerhalamanState({
    required Future<R> Function(int halaman) ambil,
    required Halaman<T> Function(R respons) halamanDari,
  })  : _ambil = ambil,
        _halamanDari = halamanDari;

  final Future<R> Function(int halaman) _ambil;
  final Halaman<T> Function(R respons) _halamanDari;

  R? _respons;
  List<T>? _daftar;
  bool _memuat = false;
  bool _memuatBerikutnya = false;
  AppException? _galat;
  AppException? _galatBerikutnya;

  /// Respons halaman terakhir yang berhasil (untuk saldo dan sejenisnya).
  R? get respons => _respons;

  /// Null sampai halaman pertama berhasil dimuat.
  List<T>? get daftar => _daftar;

  /// Jumlah seluruh data (meta.total).
  int get total => switch (_respons) {
        final R r => _halamanDari(r).total,
        null => 0,
      };
  bool get adaBerikutnya => switch (_respons) {
        final R r => _halamanDari(r).adaBerikutnya,
        null => false,
      };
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
      final respons = await _ambil(1);
      _respons = respons;
      _daftar = _halamanDari(respons).data;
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
    final sebelumnya = _respons;
    if (daftar == null ||
        sebelumnya == null ||
        !adaBerikutnya ||
        _memuat ||
        _memuatBerikutnya) {
      return;
    }
    _memuatBerikutnya = true;
    _galatBerikutnya = null;
    notifyListeners();
    try {
      final respons = await _ambil(_halamanDari(sebelumnya).halaman + 1);
      _respons = respons;
      _daftar = List.unmodifiable([...daftar, ..._halamanDari(respons).data]);
    } on AppException catch (e) {
      _galatBerikutnya = e;
    } finally {
      _memuatBerikutnya = false;
      notifyListeners();
    }
  }
}
