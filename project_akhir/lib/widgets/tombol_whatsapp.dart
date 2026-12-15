import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_config.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/services/whatsapp_service.dart';
import 'package:flutter/material.dart';

/// Tombol WhatsApp mengambang ke chat admin (Figma mk/TombolWhatsApp 17:1101).
class TombolWhatsApp extends StatelessWidget {
  const TombolWhatsApp({super.key});

  static const String asset = 'assets/images/tombol_whatsapp.png';

  /// Membuka chat WhatsApp admin; bila gagal, pesan tampil di SnackBar.
  /// Dipakai juga oleh tautan "Hubungi admin bank sampah" di Login.
  static Future<void> hubungiAdmin(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    const nomor = AppConfig.nomorWhatsAppAdmin;
    final pesanGalat = nomor.isEmpty
        ? AppStrings.galatWhatsAppBelumDiatur
        : (await bukaWhatsApp(nomor) ? null : AppStrings.galatWhatsAppGagal);
    if (pesanGalat == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesanGalat)));
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AppStrings.hubungiAdminWhatsApp,
      child: Container(
        width: AppSpacing.whatsappButtonSize,
        height: AppSpacing.whatsappButtonSize,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: AppColors.shadowTombolWhatsApp,
        ),
        child: Material(
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => hubungiAdmin(context),
            child: Image.asset(asset, fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }
}
