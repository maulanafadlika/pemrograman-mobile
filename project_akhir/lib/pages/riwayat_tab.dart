import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/data/riwayat_repository.dart';
import 'package:bank_sampah_nasabah/models/mutasi_saldo.dart';
import 'package:bank_sampah_nasabah/models/riwayat_saldo.dart';
import 'package:bank_sampah_nasabah/state/riwayat_state.dart';
import 'package:bank_sampah_nasabah/widgets/daftar_berhalaman.dart';
import 'package:bank_sampah_nasabah/widgets/item_riwayat.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_saldo.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Tab Riwayat (S-08): saldo aktif, jumlah transaksi, dan seluruh mutasi
/// saldo dengan pull-to-refresh dan pagination 15 per halaman.
class RiwayatTab extends StatelessWidget {
  const RiwayatTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<RiwayatState>(
      create: (context) =>
          buatRiwayatState(context.read<RiwayatRepository>())..muat(),
      child: DaftarBerhalaman<RiwayatSaldo, MutasiSaldo>(
        atas: const [_Judul()],
        kepala: (respons) => [
          KartuSaldo(
            saldo: respons.saldo,
            label: AppStrings.saldoAktif,
            berdiri: true,
          ),
        ],
        item: (mutasi) => ItemRiwayat(mutasi: mutasi, lengkap: true),
        pesanKosong: AppStrings.riwayatKosong,
      ),
    );
  }
}

/// "Riwayat Saldo" + jumlah transaksi (setelah data ada).
class _Judul extends StatelessWidget {
  const _Judul();

  @override
  Widget build(BuildContext context) {
    final total = context.select<RiwayatState, int?>(
      (s) => s.daftar == null ? null : s.total,
    );
    return Row(
      children: [
        Expanded(
          child:
              Text(AppStrings.riwayatSaldo, style: AppTextStyles.judulHalaman),
        ),
        if (total != null)
          Text(
            AppStrings.jumlahTransaksi(total),
            style: AppTextStyles.jumlahData,
          ),
      ],
    );
  }
}
