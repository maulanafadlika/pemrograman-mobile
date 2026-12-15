import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
import 'package:bank_sampah_nasabah/widgets/logo_bank_sampah.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// S-01 Splash: cek sesi lalu ke Beranda atau Login (PRD 4.3).
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _periksaSesi());
  }

  Future<void> _periksaSesi() async {
    final auth = context.read<AuthState>();
    await auth.periksaSesi();
    if (!mounted) return;

    final tujuan = switch (auth.status) {
      StatusAuth.masuk => AppRoutes.home,
      StatusAuth.belumMasuk => AppRoutes.login,
      StatusAuth.memeriksa => null, // gagal: tampilkan Coba lagi
    };
    if (tujuan != null) Navigator.of(context).pushReplacementNamed(tujuan);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const LogoBankSampah.besar(),
                const SizedBox(height: AppSpacing.splashGap),
                Selector<AuthState, AppException?>(
                  selector: (_, auth) => auth.galat,
                  builder: (_, galat, __) => galat == null
                      ? const _Memuat()
                      : _Galat(pesan: galat.pesan, onCobaLagi: _periksaSesi),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Memuat extends StatelessWidget {
  const _Memuat();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox.square(
          dimension: AppSpacing.loadingSplash,
          child: CircularProgressIndicator(
            strokeWidth: AppSpacing.loadingStroke,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.splashGap),
        Text(AppStrings.memuat, style: AppTextStyles.teksMemuat),
      ],
    );
  }
}

/// Tanpa koneksi atau galat server: pesan + Coba lagi (PRD S-01).
class _Galat extends StatelessWidget {
  const _Galat({required this.pesan, required this.onCobaLagi});

  final String pesan;
  final VoidCallback onCobaLagi;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(pesan,
            style: AppTextStyles.keterangan, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.lg),
        FilledButton(
          onPressed: onCobaLagi,
          child: const Text(AppStrings.cobaLagi),
        ),
      ],
    );
  }
}
