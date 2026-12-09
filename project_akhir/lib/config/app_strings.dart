/// Teks UI dalam Bahasa Indonesia, konsisten dengan istilah di web.
/// Ditambah per layar saat layarnya dikerjakan.
abstract final class AppStrings {
  static const String appName = 'Bank Sampah Nasabah';

  // Galat login (BRD FR-01). Kredensial salah tidak menyebut bagian mana
  // yang salah agar tidak membocorkan apakah akun ada.
  static const String galatKredensialSalah =
      'Email/ID Member atau password salah.';
  static const String galatBukanNasabah =
      'Akses ditolak. Aplikasi ini hanya untuk nasabah.';
}
