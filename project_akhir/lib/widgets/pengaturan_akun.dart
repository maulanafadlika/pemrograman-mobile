import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/pages/pratinjau_pdf_page.dart';
import 'package:bank_sampah_nasabah/pages/profil_page.dart';
import 'package:bank_sampah_nasabah/state/profil_state.dart';
import 'package:bank_sampah_nasabah/widgets/dialog_konfirmasi.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_putih.dart';
import 'package:bank_sampah_nasabah/widgets/menu_pengaturan.dart';
import 'package:bank_sampah_nasabah/widgets/sheet_ganti_foto.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Kartu menu Pengaturan Akun (Figma 11:1070).
class PengaturanAkun extends StatelessWidget {
  const PengaturanAkun({super.key, required this.punyaFoto});

  /// Hapus Foto hanya tampil bila nasabah punya foto (PRD S-10).
  final bool punyaFoto;

  /// Bottom sheet C-02 → galeri → unggah; hasil/galat lewat SnackBar.
  Future<void> _gantiFoto(BuildContext context) async {
    final state = context.read<ProfilState>();
    final messenger = ScaffoldMessenger.of(context);
    if (!await SheetGantiFoto.tampilkan(context)) return;
    final pesan = await state.gantiFoto();
    if (pesan == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

  /// Dialog konfirmasi → hapus; foto kembali ke default.
  Future<void> _hapusFoto(BuildContext context) async {
    final state = context.read<ProfilState>();
    final messenger = ScaffoldMessenger.of(context);
    final yakin = await DialogKonfirmasi.tampilkan(
      context,
      judul: AppStrings.hapusFoto,
      pesan: AppStrings.hapusFotoKonfirmasi,
      aksi: AppStrings.hapus,
    );
    if (!yakin) return;
    final pesan = await state.hapusFoto();
    if (pesan == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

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
    final memprosesFoto =
        context.select<ProfilState, bool>((s) => s.memprosesFoto);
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
          MenuPengaturan(
            ikon: Icons.image_outlined,
            label: AppStrings.gantiFoto,
            memuat: memprosesFoto,
            onTap: () => _gantiFoto(context),
          ),
          if (punyaFoto) ...[
            const SizedBox(height: AppSpacing.pengaturanGap),
            MenuPengaturan(
              ikon: Icons.delete_outline_rounded,
              label: AppStrings.hapusFoto,
              bahaya: true,
              onTap: memprosesFoto ? null : () => _hapusFoto(context),
            ),
          ],
          const SizedBox(height: AppSpacing.pengaturanGap),
          MenuPengaturan(
            ikon: Icons.lock_outline_rounded,
            label: AppStrings.gantiPassword,
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.gantiPassword),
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
