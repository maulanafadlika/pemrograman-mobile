import 'package:bank_sampah_nasabah/data/jadwal_repository.dart';
import 'package:bank_sampah_nasabah/models/jadwal.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:flutter/foundation.dart';

/// State Jadwal (S-07): data /jadwal tanpa pagination.
class JadwalState extends ChangeNotifier {
  JadwalState(this._repository);

  final JadwalRepository _repository;

  JadwalUmum? _data;
  bool _memuat = false;
  AppException? _galat;

  /// Null sampai pemuatan pertama berhasil.
  JadwalUmum? get data => _data;
  bool get memuat => _memuat;

  /// Galat pemuatan terakhir; data lama (bila ada) tetap ditampilkan.
  AppException? get galat => _galat;

  /// Muat atau muat ulang (pull-to-refresh, Coba lagi).
  Future<void> muat() async {
    if (_memuat) return;
    _memuat = true;
    _galat = null;
    notifyListeners();
    try {
      _data = await _repository.ambilJadwal();
    } on AppException catch (e) {
      _galat = e;
    } finally {
      _memuat = false;
      notifyListeners();
    }
  }
}
