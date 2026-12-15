import 'package:flutter/material.dart';

/// Warna aplikasi: palet Tailwind dari tampilan nasabah web (PRD 5.1).
abstract final class AppColors {
  // Hijau utama
  static const Color primary = Color(0xFF15803D); // green-700
  static const Color primaryDark = Color(0xFF14532D); // green-900
  static const Color primary50 = Color(0xFFF0FDF4); // green-50
  static const Color ikonBg = Color(0xFFDCFCE7); // green-100
  static const Color whatsapp = Color(0xFF22C55E); // green-500
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryNonaktif = Color(0x9915803D); // primary 60%

  // Netral
  static const Color background = Color(0xFFF9FAFB); // gray-50
  static const Color surface = Color(0xFFFFFFFF);
  static const Color text = Color(0xFF111827); // gray-900
  static const Color textSecondary = Color(0xFF6B7280); // gray-500
  static const Color textPlaceholder = Color(0xFF9CA3AF); // gray-400
  static const Color border = Color(0xFFE5E7EB); // gray-200
  static const Color muted = Color(0xFFF3F4F6); // gray-100, kotak ikon menu
  static const Color shadow = Color(0x1A000000); // hitam 10%
  static const Color scrim = Color(0x80121726); // overlay drawer 50%

  // Bayangan tombol WhatsApp (Figma 17:1101)
  static const Color shadowDekat = Color(0x1F000000);
  static const Color shadowJauh = Color(0x2E000000);

  // Jumlah masuk/keluar dan galat
  static const Color masuk = Color(0xFF16A34A); // green-600
  static const Color keluar = Color(0xFFDC2626); // red-600

  // Alert peringatan (yellow-100 / yellow-800)
  static const Color peringatanBg = Color(0xFFFEF9C3);
  static const Color peringatanText = Color(0xFF854D0E);

  // Info box (green-50 / green-800)
  static const Color infoBg = Color(0xFFF0FDF4);
  static const Color infoText = Color(0xFF166534);

  /// Bayangan tombol WhatsApp: 0 2 2 dan 0 6 7 (Figma 17:1101).
  static const List<BoxShadow> shadowTombolWhatsApp = [
    BoxShadow(color: shadowDekat, offset: Offset(0, 2), blurRadius: 2),
    BoxShadow(color: shadowJauh, offset: Offset(0, 6), blurRadius: 7),
  ];

  // Kartu anggota: teks isian (warna template web) dan latar sisi belakang
  static const Color teksKartuAnggota = Color(0xFF173361);
  static const Color kartuBelakangBg = Color(0xFFF4FAEF);

  /// Bayangan kartu: 0 1 2 dan 0 1 3 (Figma Shadow/Card).
  static const List<BoxShadow> shadowKartu = [
    BoxShadow(color: Color(0x0A121726), offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(color: Color(0x0F121726), offset: Offset(0, 1), blurRadius: 3),
  ];

  /// Gradien kartu saldo, kiri ke kanan (Figma 32:1233).
  static const LinearGradient saldoGradient = LinearGradient(
    colors: [primaryDark, primary],
  );
}

/// Warna badge berbentuk pill: latar warna-100, teks warna-800,
/// border warna-200 (PRD 5.2).
@immutable
class BadgeColors {
  const BadgeColors({
    required this.background,
    required this.text,
    required this.border,
  });

  final Color background;
  final Color text;
  final Color border;

  static const BadgeColors green = BadgeColors(
    background: Color(0xFFDCFCE7),
    text: Color(0xFF166534),
    border: Color(0xFFBBF7D0),
  );

  static const BadgeColors purple = BadgeColors(
    background: Color(0xFFF3E8FF),
    text: Color(0xFF6B21A8),
    border: Color(0xFFE9D5FF),
  );

  static const BadgeColors red = BadgeColors(
    background: Color(0xFFFEE2E2),
    text: Color(0xFF991B1B),
    border: Color(0xFFFECACA),
  );

  static const BadgeColors blue = BadgeColors(
    background: Color(0xFFDBEAFE),
    text: Color(0xFF1E40AF),
    border: Color(0xFFBFDBFE),
  );

  static const BadgeColors indigo = BadgeColors(
    background: Color(0xFFE0E7FF),
    text: Color(0xFF3730A3),
    border: Color(0xFFC7D2FE),
  );

  static const BadgeColors yellow = BadgeColors(
    background: Color(0xFFFEF9C3),
    text: Color(0xFF854D0E),
    border: Color(0xFFFEF08A),
  );

  static const BadgeColors orange = BadgeColors(
    background: Color(0xFFFFEDD5),
    text: Color(0xFF9A3412),
    border: Color(0xFFFED7AA),
  );

  static const BadgeColors gray = BadgeColors(
    background: Color(0xFFF3F4F6),
    text: Color(0xFF1F2937),
    border: Color(0xFFE5E7EB),
  );
}
