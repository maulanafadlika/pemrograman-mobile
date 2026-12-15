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
