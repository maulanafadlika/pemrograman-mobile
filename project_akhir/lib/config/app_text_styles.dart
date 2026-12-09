import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Tipografi Inter (PRD 5.3).
///
/// File font ada di assets/fonts untuk bobot 400, 500, 600, 700, dan 800,
/// sehingga google_fonts tidak mengunduh saat aplikasi berjalan. Bobot lain
/// belum tersedia di aset; tambahkan file-nya dulu sebelum dipakai.
abstract final class AppTextStyles {
  /// Judul halaman: 24, w700.
  static final TextStyle judulHalaman = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
  );

  /// Angka saldo di atas gradien hijau: 24, w800.
  static final TextStyle angkaSaldo = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: AppColors.onPrimary,
  );

  /// Label kecil: 12, w600, abu-abu.
  static final TextStyle labelKecil = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  /// Isi: 14, w400.
  static final TextStyle isi = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.text,
  );

  /// Isi besar: 16, w400.
  static final TextStyle isiBesar = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.text,
  );

  /// Teks tombol: 16, w600. Warna mengikuti tema tombol.
  static final TextStyle tombol = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
}
