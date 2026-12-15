import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/jadwal_repository.dart';
import 'package:bank_sampah_nasabah/models/jadwal.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/jadwal_state.dart';
import 'package:bank_sampah_nasabah/widgets/back_app_bar.dart';
import 'package:bank_sampah_nasabah/widgets/jadwal_kosong.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_jadwal.dart';
import 'package:bank_sampah_nasabah/widgets/keadaan_data.dart';
import 'package:bank_sampah_nasabah/widgets/section_header.dart';
import 'package:bank_sampah_nasabah/widgets/tombol_whatsapp.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Jadwal (S-07): satu jadwal Pengangkutan Sampah dan satu jadwal
/// Konversi Emas, seperti web; read-only, hanya pull-to-refresh.
class JadwalPage extends StatelessWidget {
  const JadwalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackAppBar(judul: AppStrings.menuJadwal),
      body: ChangeNotifierProvider(
        create: (context) =>
            JadwalState(context.read<JadwalRepository>())..muat(),
        child: const _IsiJadwal(),
      ),
      floatingActionButton: const TombolWhatsApp(),
    );
  }
}

class _IsiJadwal extends StatelessWidget {
  const _IsiJadwal();

  /// Bila muat ulang gagal saat data lama masih ada, data lama tetap tampil
  /// dan galat diberitahukan lewat SnackBar.
  Future<void> _muatUlang(BuildContext context) async {
    final state = context.read<JadwalState>();
    await state.muat();
    final galat = state.galat;
    if (!context.mounted || galat == null || state.data == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(galat.pesan)));
  }

  @override
  Widget build(BuildContext context) {
    final data = context.select<JadwalState, JadwalUmum?>((s) => s.data);
    final galat = context.select<JadwalState, AppException?>((s) => s.galat);
    final isi = <Widget>[
      if (data == null)
        galat == null
            ? const KeadaanMuat.memuat()
            : KeadaanMuat.galat(
                pesan: galat.pesan,
                onCobaLagi: context.read<JadwalState>().muat,
              )
      else ...[
        const SectionHeader(judul: AppStrings.pengangkutanSampah),
        _slot(data.angkut, AppStrings.jadwalBelumTersedia),
        const SectionHeader(judul: AppStrings.konversiEmas),
        _slot(data.konversi, AppStrings.jadwalKonversiBelumTersedia),
      ],
    ];
    return RefreshIndicator(
      onRefresh: () => _muatUlang(context),
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        // Ruang bawah agar kartu terakhir tidak tertutup tombol WhatsApp.
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg * 2 + AppSpacing.whatsappButtonSize,
        ),
        itemCount: isi.length,
        itemBuilder: (_, i) => isi[i],
        separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
      ),
    );
  }

  /// Satu kartu jadwal, atau kondisi kosong seksi (FR-06 AC-2).
  static Widget _slot(Jadwal? jadwal, String pesanKosong) => jadwal == null
      ? JadwalKosong(pesan: pesanKosong)
      : KartuJadwal(jadwal: jadwal);
}
