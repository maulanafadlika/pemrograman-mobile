import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Tipografi Inter (PRD 5.3, Figma).
///
/// File font ada di assets/fonts untuk bobot 400, 500, 600, 700, dan 800,
/// sehingga google_fonts tidak mengunduh saat aplikasi berjalan. Bobot lain
/// belum tersedia di aset; tambahkan file-nya dulu sebelum dipakai.
abstract final class AppTextStyles {
  /// Judul halaman: 24, w700.
  static final TextStyle judulHalaman = _inter(24, FontWeight.w700);

  /// Angka saldo di atas gradien hijau: 24, w800.
  static final TextStyle angkaSaldo =
      _inter(24, FontWeight.w800, AppColors.onPrimary);

  /// Label kecil: 12, w600, abu-abu.
  static final TextStyle labelKecil =
      _inter(12, FontWeight.w600, AppColors.textSecondary);

  /// Label di atas field input: 13, w600.
  static final TextStyle labelField = _inter(13, FontWeight.w600);

  /// Isi: 14, w400.
  static final TextStyle isi = _inter(14, FontWeight.w400);

  /// Isi besar: 16, w400.
  static final TextStyle isiBesar = _inter(16, FontWeight.w400);

  /// Keterangan di bawah judul: 14, w400, abu-abu.
  static final TextStyle keterangan =
      _inter(14, FontWeight.w400, AppColors.textSecondary);

  /// Placeholder field input: 14, w400, abu-abu muda.
  static final TextStyle placeholder =
      _inter(14, FontWeight.w400, AppColors.textPlaceholder);

  /// Teks kecil: 13, w400, abu-abu.
  static final TextStyle teksKecil =
      _inter(13, FontWeight.w400, AppColors.textSecondary);

  /// Teks kecil yang ditonjolkan (hijau): 13, w600.
  static final TextStyle teksKecilTonjol =
      _inter(13, FontWeight.w600, AppColors.primary);

  /// Status memuat ("Memuat…"): 13, w500, abu-abu.
  static final TextStyle teksMemuat =
      _inter(13, FontWeight.w500, AppColors.textSecondary);

  /// Pesan galat: 13, w400, merah.
  static final TextStyle galat = _inter(13, FontWeight.w400, AppColors.keluar);

  /// Teks logo "BANK SAMPAH" kecil (app bar, login): 15, w700, hijau.
  static final TextStyle logoKecil =
      _inter(15, FontWeight.w700, AppColors.primary);

  /// Teks logo "BANK SAMPAH" besar (splash): 24, w700, hijau.
  static final TextStyle logoBesar =
      _inter(24, FontWeight.w700, AppColors.primary);

  /// Judul app bar tipe Kembali: 18, w600.
  static final TextStyle judulAppBar = _inter(18, FontWeight.w600);

  /// Nama bank sampah di header drawer: 13, w700, hijau.
  static final TextStyle judulDrawer =
      _inter(13, FontWeight.w700, AppColors.primary);

  /// Item menu drawer: 14, w500; aktif 14, w600, hijau.
  static final TextStyle menu = _inter(14, FontWeight.w500);
  static final TextStyle menuAktif =
      _inter(14, FontWeight.w600, AppColors.primary);

  /// Teks kartu footer drawer: 13, w600, hijau tua.
  static final TextStyle footerDrawer =
      _inter(13, FontWeight.w600, AppColors.infoText);

  /// Label tab bottom nav: 12, w500, abu-abu; aktif 12, w600, hijau.
  static final TextStyle labelNav =
      _inter(12, FontWeight.w500, AppColors.textSecondary);
  static final TextStyle labelNavAktif =
      _inter(12, FontWeight.w600, AppColors.primary);

  /// Kartu saldo: label 13 w500 dan keterangan 12 w400 hijau muda,
  /// tautan 13 w600 putih.
  static final TextStyle labelSaldo =
      _inter(13, FontWeight.w500, AppColors.primary50);
  static final TextStyle keteranganSaldo =
      _inter(12, FontWeight.w400, AppColors.primary50);
  static final TextStyle tautanSaldo =
      _inter(13, FontWeight.w600, AppColors.onPrimary);

  /// Judul seksi ("FITUR UTAMA", "Riwayat Terbaru"): 16, w700.
  static final TextStyle judulSeksi = _inter(16, FontWeight.w700);

  /// Label kartu fitur dan tanggal jadwal: 14, w600.
  static final TextStyle isiTebal = _inter(14, FontWeight.w600);

  /// Deskripsi item riwayat: 13, w400.
  static final TextStyle isiKecil = _inter(13, FontWeight.w400);

  /// Jumlah transaksi di samping judul: 13, w500, abu-abu.
  static final TextStyle jumlahData =
      _inter(13, FontWeight.w500, AppColors.textSecondary);

  /// Pesan kotak peringatan: 13, w500, kuning tua.
  static final TextStyle peringatan =
      _inter(13, FontWeight.w500, AppColors.peringatanText);

  /// Rincian penimbangan (Figma 11:852).
  /// Kepala tabel 11 w600 abu-abu; harga per satuan 11 w400 abu-abu.
  static final TextStyle kepalaTabel =
      _inter(11, FontWeight.w600, AppColors.textSecondary);
  static final TextStyle hargaSatuan =
      _inter(11, FontWeight.w400, AppColors.textSecondary);

  /// Kategori 13 w600; subtotal 13 w500; label ringkasan 13 w400 abu-abu.
  static final TextStyle isiKecilTebal = _inter(13, FontWeight.w600);
  static final TextStyle isiKecilSedang = _inter(13, FontWeight.w500);
  static final TextStyle labelRingkasan =
      _inter(13, FontWeight.w400, AppColors.textSecondary);

  /// Potongan (Jasa Angkut, Residu): 13 w600 merah.
  static final TextStyle potongan =
      _inter(13, FontWeight.w600, AppColors.keluar);

  /// Total Diterima: label 14 w700, nilai 16 w800 hijau.
  static final TextStyle labelTotal = _inter(14, FontWeight.w700);
  static final TextStyle nilaiTotal =
      _inter(16, FontWeight.w800, AppColors.masuk);

  /// Pesan kotak info: 13, w500, hijau tua.
  static final TextStyle info = _inter(13, FontWeight.w500, AppColors.infoText);

  /// Judul kondisi kosong seksi: 13, w600, abu-abu.
  static final TextStyle judulKosong =
      _inter(13, FontWeight.w600, AppColors.textSecondary);

  /// Profil: nama 17 w700; ID member 13 w500 abu-abu.
  static final TextStyle namaProfil = _inter(17, FontWeight.w700);
  static final TextStyle idMemberProfil =
      _inter(13, FontWeight.w500, AppColors.textSecondary);

  /// Judul bottom sheet: 17, w700.
  static final TextStyle judulSheet = _inter(17, FontWeight.w700);

  /// Badge: 12, w600. Warna dari BadgeColors.
  static final TextStyle badge = _inter(12, FontWeight.w600);

  /// Jumlah riwayat: 15, w700. Warna masuk/keluar.
  static final TextStyle jumlahRiwayat = _inter(15, FontWeight.w700);

  /// Teks mini abu-abu: 12 w400 (tanggal), 12 w500 (saldo berjalan).
  static final TextStyle teksMini =
      _inter(12, FontWeight.w400, AppColors.textSecondary);
  static final TextStyle teksMiniTebal =
      _inter(12, FontWeight.w500, AppColors.textSecondary);

  /// Kotak tanggal jadwal: angka 20 w700 hijau tua, bulan 12 w600 hijau.
  static final TextStyle tanggalJadwal =
      _inter(20, FontWeight.w700, AppColors.primaryDark);
  static final TextStyle bulanJadwal =
      _inter(12, FontWeight.w600, AppColors.primary);

  /// Isian kartu anggota (ukuran desain 294 × 187, ikut diskalakan).
  static final TextStyle kartuNama =
      _inter(18, FontWeight.w800, AppColors.teksKartuAnggota);
  static final TextStyle kartuIdMember =
      _inter(12, FontWeight.w700, AppColors.teksKartuAnggota);
  static final TextStyle kartuKategori =
      _inter(16, FontWeight.w800, AppColors.teksKartuAnggota);

  /// Teks tombol: 15, w600. Warna mengikuti tema tombol.
  static final TextStyle tombol = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  static TextStyle _inter(
    double ukuran,
    FontWeight tebal, [
    Color warna = AppColors.text,
  ]) {
    return GoogleFonts.inter(
      fontSize: ukuran,
      fontWeight: tebal,
      color: warna,
    );
  }
}
