import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/konversi_repository.dart';
import 'package:bank_sampah_nasabah/models/konversi.dart';
import 'package:bank_sampah_nasabah/state/konversi_state.dart';
import 'package:bank_sampah_nasabah/widgets/back_app_bar.dart';
import 'package:bank_sampah_nasabah/widgets/daftar_berhalaman.dart';
import 'package:bank_sampah_nasabah/widgets/item_status.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_saldo.dart';
import 'package:bank_sampah_nasabah/widgets/kotak_peringatan.dart';
import 'package:bank_sampah_nasabah/widgets/section_header.dart';
import 'package:bank_sampah_nasabah/widgets/tombol_whatsapp.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Konversi (S-04): riwayat konversi logam mulia beserta status,
/// read-only (tanpa tombol ajukan atau batal).
class KonversiPage extends StatelessWidget {
  const KonversiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackAppBar(judul: AppStrings.menuKonversi),
      body: ChangeNotifierProvider<KonversiState>(
        create: (context) =>
            buatKonversiState(context.read<KonversiRepository>())..muat(),
        child: DaftarBerhalaman<RiwayatKonversi, Konversi>(
          kepala: (respons) => [
            KartuSaldo(
              saldo: respons.saldo,
              label: AppStrings.saldoAktif,
              berdiri: true,
            ),
            if (respons.adaMenunggu)
              const KotakPeringatan(pesan: AppStrings.konversiMenunggu),
            const SectionHeader(judul: AppStrings.riwayatKonversi),
          ],
          item: (konversi) => ItemStatus(
            status: konversi.status,
            warna: warnaStatusPengajuan(konversi.status.kode),
            nominal: konversi.nominal,
            tanggal: konversi.tanggal,
          ),
          pesanKosong: AppStrings.konversiKosong,
          jarak: AppSpacing.lg,
        ),
      ),
      floatingActionButton: const TombolWhatsApp(),
    );
  }
}
