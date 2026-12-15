/// Teks UI dalam Bahasa Indonesia, konsisten dengan istilah di web.
/// Ditambah per layar saat layarnya dikerjakan.
abstract final class AppStrings {
  static const String appName = 'Bank Sampah Nasabah';
  static const String logoTeks = 'BANK SAMPAH';

  // Umum
  static const String memuat = 'Memuat…';
  static const String cobaLagi = 'Coba lagi';
  static const String wajibDiisi = 'Wajib diisi';
  static const String keluar = 'Keluar';

  // S-02 Login
  static const String loginJudul = 'Masuk';
  static const String loginKeterangan =
      'Gunakan akun yang dibuat oleh admin bank sampah.';
  static const String loginLabelIdentitas = 'Email atau ID Member';
  static const String loginPlaceholderIdentitas =
      'contoh@email.com / M.001.1.2021';
  static const String loginLabelPassword = 'Password';
  static const String loginPlaceholderPassword = 'Masukkan password';
  static const String loginTombol = 'Masuk';
  static const String loginLupaPassword = 'Lupa password?';
  static const String loginHubungiAdmin = 'Hubungi admin bank sampah';
  static const String tampilkanPassword = 'Tampilkan password';
  static const String sembunyikanPassword = 'Sembunyikan password';

  // Beranda sementara (diganti di langkah Beranda)
  static const String sapaan = 'Halo,';

  // Galat login (BRD FR-01). Kredensial salah tidak menyebut bagian mana
  // yang salah agar tidak membocorkan apakah akun ada.
  static const String galatKredensialSalah =
      'Email/ID Member atau password salah.';
  static const String galatBukanNasabah =
      'Akses ditolak. Aplikasi ini hanya untuk nasabah.';
}
