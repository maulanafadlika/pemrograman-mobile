import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/models/dashboard.dart';
import 'package:bank_sampah_nasabah/pages/beranda_fitur.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
import 'package:bank_sampah_nasabah/state/beranda_state.dart';
import 'package:bank_sampah_nasabah/widgets/item_riwayat.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_anggota_depan.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_jadwal.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_putih.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_saldo.dart';
import 'package:bank_sampah_nasabah/widgets/keadaan_data.dart';
import 'package:bank_sampah_nasabah/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Tab Beranda (S-03): sapaan, kartu saldo & nasabah, fitur utama,
/// riwayat terbaru, dan jadwal pengangkutan. Butuh [BerandaState].
class BerandaTab extends StatelessWidget {
  const BerandaTab({super.key, required this.onLihatRiwayat});

  /// Pindah ke tab Riwayat.
  final VoidCallback onLihatRiwayat;

  /// Pull-to-refresh. Bila gagal saat data lama masih ada, data lama tetap
  /// tampil dan galat diberitahukan lewat SnackBar.
  Future<void> _muatUlang(BuildContext context) async {
    final state = context.read<BerandaState>();
    await state.muat();
    final galat = state.galat;
    if (!context.mounted || galat == null || state.data == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(galat.pesan)));
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => _muatUlang(context),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        // Ruang bawah agar kartu terakhir tidak tertutup tombol WhatsApp.
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg * 2 + AppSpacing.whatsappButtonSize,
        ),
        children: [
          const _Sapaan(),
          const SizedBox(height: AppSpacing.lg),
          _Ringkasan(onLihatRiwayat: onLihatRiwayat),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(judul: AppStrings.fiturUtama),
          const SizedBox(height: AppSpacing.lg),
          const GridFitur(),
          _Daftar(onLihatRiwayat: onLihatRiwayat),
        ],
      ),
    );
  }
}

class _Sapaan extends StatelessWidget {
  const _Sapaan();

  @override
  Widget build(BuildContext context) {
    final nama = context.select<AuthState, String>(
      (auth) => auth.nasabah?.nama ?? '',
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.sapaan, style: AppTextStyles.teksKecil),
        const SizedBox(height: AppSpacing.sapaanGap),
        Text(nama, style: AppTextStyles.judulHalaman),
      ],
    );
  }
}

/// Kartu saldo & nasabah, atau kondisi memuat / galat sebelum data ada.
class _Ringkasan extends StatelessWidget {
  const _Ringkasan({required this.onLihatRiwayat});

  final VoidCallback onLihatRiwayat;

  @override
  Widget build(BuildContext context) {
    final data = context.select<BerandaState, Dashboard?>((s) => s.data);
    final galat = context.select<BerandaState, AppException?>((s) => s.galat);
    if (data != null) {
      return _KartuSaldoNasabah(data: data, onLihatRiwayat: onLihatRiwayat);
    }
    if (galat != null) {
      return KeadaanMuat.galat(
        pesan: galat.pesan,
        onCobaLagi: context.read<BerandaState>().muat,
      );
    }
    return const KeadaanMuat.memuat();
  }
}

/// Satu kartu: atas saldo bergradien, bawah kartu nasabah (PRD 5.4).
class _KartuSaldoNasabah extends StatelessWidget {
  const _KartuSaldoNasabah({required this.data, required this.onLihatRiwayat});

  final Dashboard data;
  final VoidCallback onLihatRiwayat;

  @override
  Widget build(BuildContext context) {
    final tersembunyi =
        context.select<BerandaState, bool>((s) => s.saldoTersembunyi);
    return KartuPutih(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KartuSaldo(
            saldo: data.saldo,
            tersembunyi: tersembunyi,
            onAlihkan: context.read<BerandaState>().alihkanSaldo,
            onLihatRiwayat: onLihatRiwayat,
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(AppStrings.kartuNasabah, style: AppTextStyles.labelKecil),
                const SizedBox(height: AppSpacing.md),
                KartuAnggotaDepan(
                  nama: data.nama,
                  idMember: data.kartu.idMember,
                  kategori: data.kartu.kategori,
                  fotoUrl: data.kartu.fotoUrl,
                ),
                const SizedBox(height: AppSpacing.md),
                OutlinedButton(
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.profil),
                  child: const Text(AppStrings.lihatProfilKartu),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Riwayat terbaru dan jadwal pengangkutan; tampil setelah data ada.
class _Daftar extends StatelessWidget {
  const _Daftar({required this.onLihatRiwayat});

  final VoidCallback onLihatRiwayat;

  @override
  Widget build(BuildContext context) {
    final data = context.select<BerandaState, Dashboard?>((s) => s.data);
    if (data == null) return const SizedBox.shrink();
    const jarak = SizedBox(height: AppSpacing.lg);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        jarak,
        SectionHeader(
          judul: AppStrings.riwayatTerbaru,
          onTautan: onLihatRiwayat,
        ),
        if (data.riwayatTerbaru.isEmpty)
          const PesanKosong(pesan: AppStrings.riwayatKosong),
        for (final mutasi in data.riwayatTerbaru) ...[
          jarak,
          ItemRiwayat(mutasi: mutasi),
        ],
        jarak,
        SectionHeader(
          judul: AppStrings.jadwalPengangkutan,
          onTautan: () => Navigator.of(context).pushNamed(AppRoutes.jadwal),
        ),
        if (data.jadwalAngkut.isEmpty)
          const PesanKosong(pesan: AppStrings.jadwalKosong),
        for (final jadwal in data.jadwalAngkut) ...[
          jarak,
          KartuJadwal(jadwal: jadwal),
        ],
      ],
    );
  }
}
