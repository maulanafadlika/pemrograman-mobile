import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/data/kartu_repository.dart';
import 'package:bank_sampah_nasabah/models/kartu_anggota.dart';
import 'package:bank_sampah_nasabah/pages/pratinjau_pdf_page.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/kartu_state.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_anggota.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_bolak_balik.dart';
import 'package:bank_sampah_nasabah/widgets/keadaan_data.dart';
import 'package:bank_sampah_nasabah/widgets/loading_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Tab Kartu (S-09): kartu anggota depan/belakang (ketuk untuk membalik)
/// dan unduh PDF 2 halaman.
class KartuTab extends StatelessWidget {
  const KartuTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => KartuState(context.read<KartuRepository>())..muat(),
      child: const _IsiKartu(),
    );
  }
}

class _IsiKartu extends StatelessWidget {
  const _IsiKartu();

  @override
  Widget build(BuildContext context) {
    final kartu = context.select<KartuState, KartuAnggota?>((s) => s.data);
    final galat = context.select<KartuState, AppException?>((s) => s.galat);
    return RefreshIndicator(
      onRefresh: context.read<KartuState>().muat,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        // Ruang bawah agar isi tidak tertutup tombol WhatsApp.
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg * 2 + AppSpacing.whatsappButtonSize,
        ),
        children: [
          Text(AppStrings.kartuAnggota, style: AppTextStyles.judulHalaman),
          const SizedBox(height: AppSpacing.lg),
          if (kartu != null)
            _Kartu(kartu: kartu)
          else if (galat != null)
            KeadaanMuat.galat(
              pesan: galat.pesan,
              onCobaLagi: context.read<KartuState>().muat,
            )
          else
            const KeadaanMuat.memuat(),
        ],
      ),
    );
  }
}

class _Kartu extends StatelessWidget {
  const _Kartu({required this.kartu});

  final KartuAnggota kartu;

  Future<void> _unduh(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final hasil = await context.read<KartuState>().unduhPdf();
    messenger.hideCurrentSnackBar();
    if (hasil == null) {
      messenger.showSnackBar(
        const SnackBar(content: Text(AppStrings.galatUnduhPdf)),
      );
      return;
    }
    messenger.showSnackBar(
      SnackBar(
        content: const Text(AppStrings.kartuTersimpan),
        action: SnackBarAction(
          label: AppStrings.buka,
          onPressed: () => navigator.push(
            MaterialPageRoute<void>(
              builder: (_) => PratinjauPdfPage(
                namaFile: hasil.namaFile,
                isi: hasil.isi,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final membuatPdf = context.select<KartuState, bool>((s) => s.membuatPdf);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KartuBolakBalik(
          depan: KartuAnggotaDepan(
            nama: kartu.nama,
            idMember: kartu.idMember,
            kategori: kartu.kategori,
            fotoUrl: kartu.fotoUrl,
          ),
          belakang: const KartuAnggotaBelakang(),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.sync,
              size: AppSpacing.ikonPetunjuk,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              AppStrings.ketukUntukMembalik,
              style: AppTextStyles.teksMiniTebal,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        LoadingButton(
          label: AppStrings.unduhPdf,
          loading: membuatPdf,
          onPressed: () => _unduh(context),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          AppStrings.keteranganPdf,
          style: AppTextStyles.teksMini,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
