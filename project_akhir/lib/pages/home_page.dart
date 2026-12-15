import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// SEMENTARA: tujuan setelah login sampai kerangka navigasi (langkah 6)
/// dan Beranda (langkah 7) dibuat.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _keluar(BuildContext context) async {
    final navigator = Navigator.of(context);
    await context.read<AuthState>().logout();
    navigator.pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final nama = context.select<AuthState, String>(
      (auth) => auth.nasabah?.nama ?? '',
    );
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(AppStrings.sapaan, style: AppTextStyles.teksKecil),
              Text(nama, style: AppTextStyles.judulHalaman),
              const SizedBox(height: AppSpacing.xl),
              OutlinedButton(
                onPressed: () => _keluar(context),
                child: const Text(AppStrings.keluar),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
