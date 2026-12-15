import 'package:flutter/foundation.dart';

/// Perubahan foto profil selama sesi (tingkat aplikasi), agar foto baru
/// langsung tampil di Profil, app bar, dan kartu anggota tanpa menunggu
/// data dimuat ulang (PRD C-02). Direset saat keluar.
class FotoProfilState extends ChangeNotifier {
  bool _diganti = false;
  Uint8List? _isi;

  /// True bila foto diganti atau dihapus di sesi ini; tampilan memakai
  /// [isi] alih-alih foto dari API.
  bool get diganti => _diganti;

  /// Foto yang baru diunggah; null bila foto dihapus.
  Uint8List? get isi => _isi;

  void setelahUnggah(Uint8List isi) {
    _diganti = true;
    _isi = isi;
    notifyListeners();
  }

  void setelahHapus() {
    _diganti = true;
    _isi = null;
    notifyListeners();
  }

  /// Saat keluar: kembali memakai foto dari API.
  void reset() {
    if (!_diganti) return;
    _diganti = false;
    _isi = null;
    notifyListeners();
  }
}
