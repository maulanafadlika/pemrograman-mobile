import 'package:bank_sampah_nasabah/data/kartu_repository.dart';
import 'package:bank_sampah_nasabah/models/kartu_anggota.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/services/kartu_pdf.dart' as kartu_pdf;
import 'package:bank_sampah_nasabah/services/penyimpanan_file.dart' as berkas;
import 'package:flutter/foundation.dart';

typedef PembuatPdfKartu = Future<Uint8List> Function(KartuAnggota kartu);
typedef PenyimpanPdf = Future<String?> Function(String namaFile, Uint8List isi);

/// PDF kartu yang sudah dibuat dan disimpan.
@immutable
class UnduhanPdf {
  const UnduhanPdf({required this.namaFile, required this.isi, this.lokasi});

  final String namaFile;
  final Uint8List isi;

  /// Lokasi berkas di perangkat; null bila diunduh lewat browser.
  final String? lokasi;
}

/// State Kartu Anggota: data /kartu-anggota dan pembuatan PDF.
class KartuState extends ChangeNotifier {
  KartuState(
    this._repository, {
    PembuatPdfKartu buatPdf = kartu_pdf.buatPdfKartu,
    PenyimpanPdf simpanPdf = berkas.simpanPdf,
  })  : _buatPdf = buatPdf,
        _simpanPdf = simpanPdf;

  final KartuRepository _repository;
  final PembuatPdfKartu _buatPdf;
  final PenyimpanPdf _simpanPdf;

  KartuAnggota? _data;
  bool _memuat = false;
  AppException? _galat;
  bool _membuatPdf = false;

  KartuAnggota? get data => _data;
  bool get memuat => _memuat;
  AppException? get galat => _galat;

  /// True selama PDF dibuat dan disimpan (tombol menampilkan progres).
  bool get membuatPdf => _membuatPdf;

  Future<void> muat() async {
    if (_memuat) return;
    _memuat = true;
    _galat = null;
    notifyListeners();
    try {
      _data = await _repository.ambilKartu();
    } on AppException catch (e) {
      _galat = e;
    } finally {
      _memuat = false;
      notifyListeners();
    }
  }

  /// Membuat dan menyimpan PDF 2 halaman. Null bila gagal atau data belum
  /// ada.
  Future<UnduhanPdf?> unduhPdf() async {
    final kartu = _data;
    if (kartu == null || _membuatPdf) return null;
    _membuatPdf = true;
    notifyListeners();
    try {
      final isi = await _buatPdf(kartu);
      final namaFile = kartu_pdf.namaFilePdfKartu(kartu);
      final lokasi = await _simpanPdf(namaFile, isi);
      return UnduhanPdf(namaFile: namaFile, isi: isi, lokasi: lokasi);
    } on Exception catch (e) {
      debugPrint('Gagal membuat PDF kartu: $e');
      return null;
    } finally {
      _membuatPdf = false;
      notifyListeners();
    }
  }
}
