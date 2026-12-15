import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/services/pemilih_foto.dart';
import 'package:bank_sampah_nasabah/services/penyimpanan_file.dart' as berkas;
import 'package:bank_sampah_nasabah/services/penyimpanan_file.dart'
    show PenyimpanPdf, UnduhanPdf;
import 'package:bank_sampah_nasabah/state/foto_profil_state.dart';
import 'package:flutter/foundation.dart';

/// State Profil (S-10): data akun, ganti/hapus foto (C-02), dan unduh
/// manual book.
class ProfilState extends ChangeNotifier {
  ProfilState(
    this._repository, {
    FotoProfilState? fotoSesi,
    PemilihFoto pilihFoto = pilihFotoDariGaleri,
    PenyimpanPdf simpanPdf = berkas.simpanPdf,
  })  : _fotoSesi = fotoSesi,
        _pilihFoto = pilihFoto,
        _simpanPdf = simpanPdf;

  /// Batas foto 2 MB, sama dengan validasi web (`max:2048` KB).
  static const int batasUkuranFoto = 2048 * 1024;

  /// Ekstensi gambar yang diterima aturan `image` Laravel.
  static const Set<String> ekstensiGambar = {
    'jpg',
    'jpeg',
    'png',
    'gif',
    'bmp',
    'webp',
  };

  /// Nama berkas manual book, sama dengan di server web.
  static const String namaFileManualBook = 'manual-book-nasabah.pdf';

  final ProfilRepository _repository;
  final FotoProfilState? _fotoSesi;
  final PemilihFoto _pilihFoto;
  final PenyimpanPdf _simpanPdf;

  Profil? _data;
  bool _memuat = false;
  AppException? _galat;
  bool _mengunduhManualBook = false;
  bool _memprosesFoto = false;

  /// Null sampai pemuatan pertama berhasil.
  Profil? get data => _data;
  bool get memuat => _memuat;

  /// Galat pemuatan terakhir; data lama (bila ada) tetap ditampilkan.
  AppException? get galat => _galat;
  bool get mengunduhManualBook => _mengunduhManualBook;

  /// Sedang mengunggah atau menghapus foto.
  bool get memprosesFoto => _memprosesFoto;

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

  /// Pilih foto dari galeri, periksa, lalu unggah. Mengembalikan pesan
  /// untuk SnackBar (berhasil atau galat), atau null bila batal memilih.
  Future<String?> gantiFoto() async {
    final profil = _data;
    if (profil == null || _memprosesFoto) return null;
    final FotoDipilih? foto;
    try {
      foto = await _pilihFoto();
    } on Exception {
      return AppStrings.galatPilihFoto;
    }
    if (foto == null) return null;
    final ekstensi = foto.namaFile.split('.').last.toLowerCase();
    if (!ekstensiGambar.contains(ekstensi)) {
      return AppStrings.galatFotoBukanGambar;
    }
    if (foto.isi.length > batasUkuranFoto) {
      return AppStrings.galatFotoTerlaluBesar;
    }
    return _prosesFoto(() async {
      final url = await _repository.unggahFoto(foto!);
      _data = profil.denganFoto(url ?? profil.fotoUrl);
      _fotoSesi?.setelahUnggah(foto.isi);
      return AppStrings.fotoDiperbarui;
    });
  }

  /// Hapus foto (setelah dikonfirmasi). Mengembalikan pesan untuk SnackBar.
  Future<String?> hapusFoto() async {
    final profil = _data;
    if (profil == null || _memprosesFoto) return null;
    return _prosesFoto(() async {
      await _repository.hapusFoto();
      _data = profil.denganFoto(null);
      _fotoSesi?.setelahHapus();
      return AppStrings.fotoDihapus;
    });
  }

  /// Jalankan unggah/hapus dengan penanda proses; galat server (422 per
  /// field `foto`, atau pesan umum) dikembalikan sebagai pesan.
  Future<String> _prosesFoto(Future<String> Function() aksi) async {
    _memprosesFoto = true;
    notifyListeners();
    try {
      return await aksi();
    } on AppException catch (e) {
      return e.galatField['foto'] ?? e.pesan;
    } finally {
      _memprosesFoto = false;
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
