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

  // Navigasi (CLAUDE.md bagian Navigasi, Figma C-01, 9:721)
  static const String namaBankSampah = 'BANK SAMPAH FAIDA CENDIKIA PERDANA';
  static const String menuBeranda = 'Beranda';
  static const String menuKonversi = 'Konversi';
  static const String menuTransaksi = 'Transaksi Penimbangan';
  static const String menuPencairan = 'Pencairan Dana';
  static const String menuJadwal = 'Jadwal';
  static const String menuProfil = 'Profil';
  static const String tabBeranda = 'Beranda';
  static const String tabRiwayat = 'Riwayat';
  static const String tabKartu = 'Kartu';
  static const String footerDrawer =
      'Bank Sampah Untuk Lingkungan Yang Lebih Bersih';
  static const String bukaMenu = 'Buka menu';
  static const String tutupMenu = 'Tutup menu';
  static const String kembali = 'Kembali';
  static const String hubungiAdminWhatsApp = 'Hubungi admin lewat WhatsApp';
  static const String galatWhatsAppBelumDiatur =
      'Nomor WhatsApp admin belum diatur.';
  static const String galatWhatsAppGagal = 'Tidak dapat membuka WhatsApp.';

  // Isi sementara (diganti saat layarnya dikerjakan)
  static const String sapaan = 'Halo,';
  static const String sedangDikerjakan = 'Halaman ini sedang dikerjakan.';

  // Keluar (PRD 4.3: dialog konfirmasi)
  static const String keluarJudul = 'Keluar';
  static const String keluarKonfirmasi =
      'Apakah Anda yakin ingin keluar dari aplikasi?';
  static const String batal = 'Batal';

  // Galat login (BRD FR-01). Kredensial salah tidak menyebut bagian mana
  // yang salah agar tidak membocorkan apakah akun ada.
  static const String galatKredensialSalah =
      'Email/ID Member atau password salah.';
  static const String galatBukanNasabah =
      'Akses ditolak. Aplikasi ini hanya untuk nasabah.';
}
