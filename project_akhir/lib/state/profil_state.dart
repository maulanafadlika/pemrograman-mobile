import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/services/penyimpanan_file.dart' as berkas;
import 'package:bank_sampah_nasabah/services/penyimpanan_file.dart'
    show PenyimpanPdf, UnduhanPdf;
import 'package:flutter/foundation.dart';

/// State Profil (S-10): data akun dan unduh manual book.
class ProfilState extends ChangeNotifier {
  ProfilState(
    this._repository, {
    PenyimpanPdf simpanPdf = berkas.simpanPdf,
  }) : _simpanPdf = simpanPdf;

  /// Nama berkas manual book, sama dengan di server web.
  static const String namaFileManualBook = 'manual-book-nasabah.pdf';

  final ProfilRepository _repository;
  final PenyimpanPdf _simpanPdf;

  Profil? _data;
  bool _memuat = false;
  AppException? _galat;
  bool _mengunduhManualBook = false;

  /// Null sampai pemuatan pertama berhasil.
  Profil? get data => _data;
  bool get memuat => _memuat;

  /// Galat pemuatan terakhir; data lama (bila ada) tetap ditampilkan.
  AppException? get galat => _galat;
  bool get mengunduhManualBook => _mengunduhManualBook;

  /// Muat atau muat ulang (pull-to-refresh, Coba lagi).
  Future<void> muat() async {
    if (_memuat) return;
    _memuat = true;
    _galat = null;
    notifyListeners();
    try {
      _data = await _repository.ambilProfil();
    } on AppException catch (e) {
      _galat = e;
    } finally {
      _memuat = false;
      notifyListeners();
    }
  }

  /// Unduh lalu simpan manual book. Null bila gagal atau sedang berjalan.
  Future<UnduhanPdf?> unduhManualBook() async {
    if (_mengunduhManualBook) return null;
    _mengunduhManualBook = true;
    notifyListeners();
    try {
      final isi = await _repository.unduhManualBook();
      final lokasi = await _simpanPdf(namaFileManualBook, isi);
      return UnduhanPdf(namaFile: namaFileManualBook, isi: isi, lokasi: lokasi);
    } on Exception {
      // AppException dari API maupun galat menyimpan berkas.
      return null;
    } finally {
      _mengunduhManualBook = false;
      notifyListeners();
    }
  }
}
