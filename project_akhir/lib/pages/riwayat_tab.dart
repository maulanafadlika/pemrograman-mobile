import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/data/riwayat_repository.dart';
import 'package:bank_sampah_nasabah/models/mutasi_saldo.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/riwayat_state.dart';
import 'package:bank_sampah_nasabah/widgets/item_riwayat.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_saldo.dart';
import 'package:bank_sampah_nasabah/widgets/keadaan_data.dart';
import 'package:bank_sampah_nasabah/widgets/muat_berikutnya.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Tab Riwayat (S-08): saldo aktif, jumlah transaksi, dan seluruh mutasi
/// saldo dengan pull-to-refresh dan pagination 15 per halaman.
class RiwayatTab extends StatelessWidget {
  const RiwayatTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) =>
          RiwayatState(context.read<RiwayatRepository>())..muat(),
      child: const _DaftarRiwayat(),
    );
  }
}

class _DaftarRiwayat extends StatefulWidget {
  const _DaftarRiwayat();

  @override
  State<_DaftarRiwayat> createState() => _DaftarRiwayatState();
}

class _DaftarRiwayatState extends State<_DaftarRiwayat> {
  /// Halaman berikutnya dimuat saat sisa gulir kurang dari jarak ini.
  static const double _ambangMuat = 300;

  final ScrollController _gulir = ScrollController();

  @override
  void initState() {
    super.initState();
    _gulir.addListener(_cekUjung);
  }

  @override
  void dispose() {
    _gulir.dispose();
    super.dispose();
  }

  void _cekUjung() {
    final state = context.read<RiwayatState>();
    if (_gulir.position.extentAfter < _ambangMuat &&
        state.galatBerikutnya == null) {
      state.muatBerikutnya();
    }
  }

  /// Bila muat ulang gagal saat daftar lama masih ada, daftar lama tetap
  /// tampil dan galat diberitahukan lewat SnackBar.
  Future<void> _muatUlang() async {
    final state = context.read<RiwayatState>();
    await state.muat();
    final galat = state.galat;
    if (!mounted || galat == null || state.daftar == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(galat.pesan)));
  }

  @override
  Widget build(BuildContext context) {
    final daftar =
        context.select<RiwayatState, List<MutasiSaldo>?>((s) => s.daftar);
    final galat = context.select<RiwayatState, AppException?>((s) => s.galat);
    // Halaman pertama mungkin belum memenuhi layar: cek ujung setelah tampil.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _gulir.hasClients) _cekUjung();
    });
    final isi = <Widget>[
      const _Judul(),
      if (daftar == null)
        galat == null
            ? const KeadaanMuat.memuat()
            : KeadaanMuat.galat(
                pesan: galat.pesan,
                onCobaLagi: context.read<RiwayatState>().muat,
              )
      else ...[
        const _Saldo(),
        if (daftar.isEmpty) const PesanKosong(pesan: AppStrings.riwayatKosong),
        for (final mutasi in daftar) ItemRiwayat(mutasi: mutasi, lengkap: true),
        const _Footer(),
      ],
    ];
    return RefreshIndicator(
      onRefresh: _muatUlang,
      child: ListView.separated(
        controller: _gulir,
        physics: const AlwaysScrollableScrollPhysics(),
        // Ruang bawah agar item terakhir tidak tertutup tombol WhatsApp.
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

class _Saldo extends StatelessWidget {
  const _Saldo();

  @override
  Widget build(BuildContext context) {
    final saldo = context.select<RiwayatState, int>((s) => s.saldo);
    return KartuSaldo(
      saldo: saldo,
      label: AppStrings.saldoAktif,
      berdiri: true,
    );
  }
}

/// Bawah daftar: memuat halaman berikutnya, atau galatnya + Coba lagi.
class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final (memuat, galat) = context.select<RiwayatState, (bool, AppException?)>(
      (s) => (s.memuatBerikutnya, s.galatBerikutnya),
    );
    if (memuat) return const MuatBerikutnya.memuat();
    if (galat != null) {
      return MuatBerikutnya.galat(
        pesan: galat.pesan,
        onCobaLagi: context.read<RiwayatState>().muatBerikutnya,
      );
    }
    return const SizedBox.shrink();
  }
}
