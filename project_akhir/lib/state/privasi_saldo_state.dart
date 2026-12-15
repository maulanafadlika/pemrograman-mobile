import 'package:flutter/foundation.dart';

/// Pilihan tampil/sembunyikan nominal saldo (ikon mata). Satu untuk seluruh
/// aplikasi sehingga diingat selama aplikasi terbuka dan sama di setiap
/// layar yang menampilkan saldo (PRD S-03).
class PrivasiSaldoState extends ChangeNotifier {
  bool _tersembunyi = false;

  bool get tersembunyi => _tersembunyi;

  void alihkan() {
    _tersembunyi = !_tersembunyi;
    notifyListeners();
  }
}
