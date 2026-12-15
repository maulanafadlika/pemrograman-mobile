import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:bank_sampah_nasabah/pages/pratinjau_pdf_page.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
import 'package:bank_sampah_nasabah/state/profil_state.dart';
import 'package:bank_sampah_nasabah/widgets/back_app_bar.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_info_akun.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_putih.dart';
import 'package:bank_sampah_nasabah/widgets/keadaan_data.dart';
import 'package:bank_sampah_nasabah/widgets/menu_pengaturan.dart';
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
        create: (context) =>
            ProfilState(context.read<ProfilRepository>())..muat(),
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
          _Pengaturan(punyaFoto: data.fotoUrl != null),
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

/// Kartu menu Pengaturan Akun (Figma 11:1070).
class _Pengaturan extends StatelessWidget {
  const _Pengaturan({required this.punyaFoto});

  /// Hapus Foto hanya tampil bila nasabah punya foto (PRD S-10).
  final bool punyaFoto;

  Future<void> _unduhManualBook(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final unduhan = await context.read<ProfilState>().unduhManualBook();
    messenger.hideCurrentSnackBar();
    if (unduhan == null) {
      messenger.showSnackBar(
        const SnackBar(content: Text(AppStrings.galatUnduhManualBook)),
      );
      return;
    }
    messenger.showSnackBar(
      SnackBar(
        content: const Text(AppStrings.manualBookTersimpan),
        action: SnackBarAction(
          label: AppStrings.buka,
          onPressed: () => navigator.push(
            MaterialPageRoute<void>(
              builder: (_) => PratinjauPdfPage(
                namaFile: unduhan.namaFile,
                isi: unduhan.isi,
                judul: AppStrings.pratinjauManualBook,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mengunduh =
        context.select<ProfilState, bool>((s) => s.mengunduhManualBook);
    return KartuPutih(
      padding: const EdgeInsets.all(AppSpacing.pengaturanPadding),
      child: Column(
        children: [
          MenuPengaturan(
            ikon: Icons.credit_card_outlined,
            label: AppStrings.lihatKartuAnggota,
            onTap: () => Navigator.of(context).pop(ProfilPage.hasilLihatKartu),
          ),
          const SizedBox(height: AppSpacing.pengaturanGap),
          // Ganti Foto (C-02) dan Ganti Password (S-11) disambungkan
          // di langkah berikutnya.
          const MenuPengaturan(
            ikon: Icons.image_outlined,
            label: AppStrings.gantiFoto,
            onTap: null,
          ),
          if (punyaFoto) ...[
            const SizedBox(height: AppSpacing.pengaturanGap),
            const MenuPengaturan(
              ikon: Icons.delete_outline_rounded,
              label: AppStrings.hapusFoto,
              bahaya: true,
              onTap: null,
            ),
          ],
          const SizedBox(height: AppSpacing.pengaturanGap),
          const MenuPengaturan(
            ikon: Icons.lock_outline_rounded,
            label: AppStrings.gantiPassword,
            onTap: null,
          ),
          const SizedBox(height: AppSpacing.pengaturanGap),
          MenuPengaturan(
            ikon: Icons.menu_book_outlined,
            label: AppStrings.unduhManualBook,
            memuat: mengunduh,
            onTap: () => _unduhManualBook(context),
          ),
        ],
      ),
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
