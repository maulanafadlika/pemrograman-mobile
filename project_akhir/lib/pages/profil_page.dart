import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
import 'package:bank_sampah_nasabah/state/foto_profil_state.dart';
import 'package:bank_sampah_nasabah/state/profil_state.dart';
import 'package:bank_sampah_nasabah/widgets/back_app_bar.dart';
import 'package:bank_sampah_nasabah/widgets/dialog_konfirmasi.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_info_akun.dart';
import 'package:bank_sampah_nasabah/widgets/keadaan_data.dart';
import 'package:bank_sampah_nasabah/widgets/pengaturan_akun.dart';
import 'package:bank_sampah_nasabah/widgets/section_header.dart';
import 'package:bank_sampah_nasabah/widgets/tombol_whatsapp.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Profil (S-10): informasi akun, pengaturan akun, dan tombol Keluar.
class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  /// Hasil pop saat "Lihat Kartu Anggota": layar utama pindah ke tab Kartu.
  static const String hasilLihatKartu = 'lihat_kartu';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackAppBar(judul: AppStrings.menuProfil),
      body: ChangeNotifierProvider(
        create: (context) => ProfilState(
          context.read<ProfilRepository>(),
          fotoSesi: context.read<FotoProfilState?>(),
        )..muat(),
        child: const _IsiProfil(),
      ),
      floatingActionButton: const TombolWhatsApp(),
    );
  }
}

class _IsiProfil extends StatelessWidget {
  const _IsiProfil();

  @override
  Widget build(BuildContext context) {
    final data = context.select<ProfilState, Profil?>((s) => s.data);
    final galat = context.select<ProfilState, AppException?>((s) => s.galat);
    return ListView(
      // Ruang bawah agar tombol Keluar tidak tertutup tombol WhatsApp.
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg * 2 + AppSpacing.whatsappButtonSize,
      ),
      children: [
        if (data != null) ...[
          KartuInfoAkun(profil: data),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(judul: AppStrings.pengaturanAkun),
          const SizedBox(height: AppSpacing.lg),
          PengaturanAkun(punyaFoto: data.fotoUrl != null),
        ] else if (galat != null)
          KeadaanMuat.galat(
            pesan: galat.pesan,
            onCobaLagi: context.read<ProfilState>().muat,
          )
        else
          const KeadaanMuat.memuat(),
        const SizedBox(height: AppSpacing.lg),
        // Keluar tetap tersedia walau profil gagal dimuat.
        const _TombolKeluar(),
      ],
    );
  }
}

/// Tombol Keluar merah (Figma Button Bahaya 9:726) + dialog konfirmasi.
class _TombolKeluar extends StatelessWidget {
  const _TombolKeluar();

  /// Konfirmasi → logout → Login, tanpa bisa kembali dengan tombol back.
  Future<void> _keluar(BuildContext context) async {
    final navigator = Navigator.of(context);
    final auth = context.read<AuthState>();
    final fotoSesi = context.read<FotoProfilState?>();
    final yakin = await DialogKonfirmasi.tampilkan(
      context,
      judul: AppStrings.keluarJudul,
      pesan: AppStrings.keluarKonfirmasi,
      aksi: AppStrings.keluar,
    );
    if (!yakin) return;
    await auth.logout();
    fotoSesi?.reset();
    navigator.pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.keluar,
        backgroundColor: AppColors.surface,
        side: BorderSide(color: BadgeColors.red.border),
      ),
      onPressed: () => _keluar(context),
      child: const Text(AppStrings.keluar),
    );
  }
}
