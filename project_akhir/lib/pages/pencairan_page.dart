import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/pencairan_repository.dart';
import 'package:bank_sampah_nasabah/models/pencairan.dart';
import 'package:bank_sampah_nasabah/state/pencairan_state.dart';
import 'package:bank_sampah_nasabah/widgets/back_app_bar.dart';
import 'package:bank_sampah_nasabah/widgets/daftar_berhalaman.dart';
import 'package:bank_sampah_nasabah/widgets/item_pencairan.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_saldo.dart';
import 'package:bank_sampah_nasabah/widgets/kotak_info.dart';
import 'package:bank_sampah_nasabah/widgets/section_header.dart';
import 'package:bank_sampah_nasabah/widgets/tombol_whatsapp.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Pencairan Dana (S-06): riwayat pencairan beserta status dan metode,
/// read-only (tanpa form pengajuan, FR-05 AC-2).
class PencairanPage extends StatelessWidget {
  const PencairanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackAppBar(judul: AppStrings.menuPencairan),
      body: ChangeNotifierProvider<PencairanState>(
        create: (context) =>
            buatPencairanState(context.read<PencairanRepository>())..muat(),
        child: DaftarBerhalaman<RiwayatPencairan, Pencairan>(
          kepala: (respons) => [
            KartuSaldo(
              saldo: respons.saldo,
              label: AppStrings.saldoAktif,
              berdiri: true,
            ),
            const KotakInfo.info(pesan: AppStrings.infoPencairan),
            const SectionHeader(judul: AppStrings.riwayatPencairan),
          ],
          item: (pencairan) => ItemPencairan(pencairan: pencairan),
          pesanKosong: AppStrings.pencairanKosong,
          jarak: AppSpacing.lg,
        ),
      ),
      floatingActionButton: const TombolWhatsApp(),
    );
  }
}
