import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Logo bank sampah + teks "BANK SAMPAH" (Figma mk/Logo 9:650).
class LogoBankSampah extends StatelessWidget {
  /// Ukuran kecil: app bar dan Login.
  const LogoBankSampah({super.key})
      : _tinggi = AppSpacing.logoKecil,
        _jarak = AppSpacing.sm,
        _besar = false;

  /// Ukuran besar: Splash.
  const LogoBankSampah.besar({super.key})
      : _tinggi = AppSpacing.logoBesar,
        _jarak = AppSpacing.md,
        _besar = true;

  static const String asset = 'assets/images/logo.png';

  final double _tinggi;
  final double _jarak;
  final bool _besar;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(asset, height: _tinggi, fit: BoxFit.contain),
        SizedBox(width: _jarak),
        Text(
          AppStrings.logoTeks,
          style: _besar ? AppTextStyles.logoBesar : AppTextStyles.logoKecil,
        ),
      ],
    );
  }
}
