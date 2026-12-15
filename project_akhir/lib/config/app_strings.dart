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
  static const String sedangDikerjakan = 'Halaman ini sedang dikerjakan.';

  // Beranda (S-03, Figma 10:577)
  static const String sapaan = 'Halo,';
  static const String saldoAnda = 'SALDO ANDA';
  static const String saldoTersembunyi = 'Rp. •••••••';
  static const String tampilkanSaldo = 'Tampilkan saldo';
  static const String sembunyikanSaldo = 'Sembunyikan saldo';
  static const String keteranganSaldo =
      'Saldo dapat berubah sesuai transaksi yang dilakukan.';
  static const String lihatRiwayat = 'Lihat riwayat ›';
  static const String kartuNasabah = 'KARTU NASABAH';
  static const String lihatProfilKartu = 'Lihat Profil & Kartu';
  static const String fiturUtama = 'FITUR UTAMA';
  static const String riwayatTerbaru = 'Riwayat Terbaru';
  static const String jadwalPengangkutan = 'Jadwal Pengangkutan';
  static const String lihatSemua = 'Lihat semua';
  static const String riwayatKosong = 'Belum ada riwayat.';
  static const String jadwalKosong = 'Belum ada jadwal pengangkutan.';
  static const String saldoBerjalan = 'Saldo';
  static const String tanpaTanggal = '-';

  // Riwayat Saldo (S-08, Figma 10:709)
  static const String riwayatSaldo = 'Riwayat Saldo';
  static const String saldoAktif = 'Saldo Aktif';
  static const String memuatLebihBanyak = 'Memuat lebih banyak…';
  static String jumlahTransaksi(int jumlah) => '$jumlah transaksi';

  // Kartu Anggota (S-09, Figma 10:812)
  static const String kartuAnggota = 'Kartu Anggota';
  static const String ketukUntukMembalik = 'Ketuk kartu untuk membalik';
  static const String balikKartu = 'Balik kartu';
  static const String unduhPdf = 'Unduh PDF';
  static const String keteranganPdf =
      'PDF 2 halaman · ukuran kartu 85,6 × 53,98 mm';
  static const String kartuTersimpan = 'Kartu anggota tersimpan.';
  static const String buka = 'Buka';
  static const String galatUnduhPdf = 'Gagal membuat PDF kartu. Coba lagi.';
  static const String pratinjauKartu = 'Kartu Anggota (PDF)';

  // Konversi (S-04, Figma 11:784)
  static const String riwayatKonversi = 'Riwayat Konversi';
  static const String konversiKosong = 'Belum ada riwayat konversi.';
  static const String konversiMenunggu =
      'Ada pengajuan konversi yang menunggu persetujuan.';

  // Transaksi Penimbangan (S-05, Figma 11:846)
  static const String penimbanganKosong = 'Belum ada transaksi penimbangan.';
  static const String kolomKategori = 'KATEGORI';
  static const String kolomBerat = 'BERAT';
  static const String kolomSubtotal = 'SUBTOTAL';
  static const String totalSampah = 'Total Sampah';
  static const String jasaAngkut = 'Jasa Angkut';
  static const String residuKebijakan = 'Residu Kebijakan';
  static const String totalDiterima = 'Total Diterima';
  static String hargaPerSatuan(String harga, String satuan) =>
      '@ $harga/$satuan';

  // Pencairan Dana (S-06, Figma 11:929)
  static const String riwayatPencairan = 'Riwayat Pencairan';
  static const String pencairanKosong = 'Belum ada riwayat pencairan.';
  static const String infoPencairan =
      'Untuk mengajukan pencairan, hubungi admin langsung.';
  static const String metodeTunai = 'Tunai';
  static const String metodeTransfer = 'Transfer';

  // Jadwal (S-07, Figma 11:982)
  static const String pengangkutanSampah = 'Pengangkutan Sampah';
  static const String konversiEmas = 'Konversi Emas';
  static const String jadwalBelumTersedia = 'Jadwal belum tersedia';
  static const String jadwalKonversiBelumTersedia =
      'Jadwal konversi belum tersedia';

  // Profil (S-10, Figma 11:1040)
  static const String labelEmail = 'Email';
  static const String labelNoTelepon = 'No. Telepon';
  static const String labelAlamat = 'Alamat';
  static const String pengaturanAkun = 'Pengaturan Akun';
  static const String lihatKartuAnggota = 'Lihat Kartu Anggota';
  static const String gantiFoto = 'Ganti Foto';
  static const String hapusFoto = 'Hapus Foto';
  static const String gantiPassword = 'Ganti Password';
  static const String unduhManualBook = 'Unduh Manual Book';
  static const String manualBookTersimpan = 'Manual book tersimpan.';
  static const String galatUnduhManualBook =
      'Gagal mengunduh manual book. Coba lagi.';
  static const String pratinjauManualBook = 'Manual Book (PDF)';

  // Ganti / hapus foto (C-02, Figma 11:1162; PRD 7.2)
  static const String keteranganFoto = 'Format gambar · maksimal 2 MB';
  static const String pilihDariGaleri = 'Pilih dari Galeri';
  static const String galatFotoTerlaluBesar = 'Ukuran foto maksimal 2 MB';
  static const String galatFotoBukanGambar = 'File harus berupa gambar';
  static const String galatPilihFoto = 'Tidak dapat membuka galeri.';
  static const String fotoDiperbarui = 'Foto profil berhasil diperbarui.';
  static const String fotoDihapus = 'Foto profil berhasil dihapus.';
  static const String hapusFotoKonfirmasi =
      'Apakah Anda yakin ingin menghapus foto profil?';
  static const String hapus = 'Hapus';

  // Ganti password (S-11, Figma 11:1123; PRD 7.2)
  static const String infoGantiPassword =
      'Password baru minimal 5 karakter dan berlaku juga untuk login di web.';
  static const String labelPasswordLama = 'Password Lama';
  static const String labelPasswordBaru = 'Password Baru';
  static const String labelKonfirmasiPassword = 'Konfirmasi Password Baru';
  static const String placeholderPasswordLama = 'Masukkan password lama';
  static const String placeholderPasswordBaru = 'Minimal 5 karakter';
  static const String placeholderKonfirmasiPassword = 'Ulangi password baru';
  static const String simpan = 'Simpan';
  static const String galatPasswordLama = 'Password lama salah';
  static const String galatMinimalPassword = 'Minimal 5 karakter';
  static const String galatKonfirmasiPassword =
      'Konfirmasi password tidak cocok';
  static const String passwordDiubah = 'Password berhasil diubah';

  // Jenis riwayat saldo dan status jadwal (badge, CLAUDE.md)
  static const String jenisPenimbangan = 'Penimbangan';
  static const String jenisKonversi = 'Konversi';
  static const String jenisPencairan = 'Pencairan';
  static const String jenisPenyesuaian = 'Penyesuaian';
  static const String jenisJasaAngkut = 'Jasa Angkut';
  static const String jenisBagiHasil = 'Bagi Hasil';
  static const String jenisLainnya = 'Lainnya';
  static const String jadwalHariIni = 'Hari Ini';
  static const String jadwalAkanDatang = 'Akan Datang';
  static const String jadwalSelesai = 'Selesai';

  // Galat umum data
  static const String galatMemuat = 'Gagal memuat data. Periksa koneksi Anda.';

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
