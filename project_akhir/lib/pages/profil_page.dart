import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/pages/sementara_page.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
import 'package:bank_sampah_nasabah/widgets/back_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// SEMENTARA: S-10 Profil baru berisi tombol Keluar. Isi lengkap dibuat
/// di langkah Profil.
class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  /// Konfirmasi → logout → Login, tanpa bisa kembali dengan tombol back.
  Future<void> _keluar(BuildContext context) async {
    final navigator = Navigator.of(context);
    final auth = context.read<AuthState>();
    final yakin = await showDialog<bool>(
      context: context,
      builder: (_) => const _DialogKeluar(),
    );
    if (yakin != true) return;
    await auth.logout();
    navigator.pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackAppBar(judul: AppStrings.menuProfil),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Expanded(
            child: KontenSementara(judul: AppStrings.menuProfil),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: OutlinedButton(
              onPressed: () => _keluar(context),
              child: const Text(AppStrings.keluar),
            ),
          ),
        ],
      ),
    );
  }
}

class _DialogKeluar extends StatelessWidget {
  const _DialogKeluar();

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    return AlertDialog(
      title: const Text(AppStrings.keluarJudul),
      content: const Text(AppStrings.keluarKonfirmasi),
      actions: [
        TextButton(
          onPressed: () => navigator.pop(false),
          child: const Text(AppStrings.batal),
        ),
        TextButton(
          style: TextButton.styleFrom(foregroundColor: AppColors.keluar),
          onPressed: () => navigator.pop(true),
          child: const Text(AppStrings.keluar),
        ),
      ],
    );
  }
}
