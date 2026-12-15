import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/penimbangan_repository.dart';
import 'package:bank_sampah_nasabah/models/halaman.dart';
import 'package:bank_sampah_nasabah/models/penimbangan.dart';
import 'package:bank_sampah_nasabah/state/penimbangan_state.dart';
import 'package:bank_sampah_nasabah/widgets/back_app_bar.dart';
import 'package:bank_sampah_nasabah/widgets/daftar_berhalaman.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_penimbangan.dart';
import 'package:bank_sampah_nasabah/widgets/tombol_whatsapp.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Transaksi Penimbangan (S-05): riwayat penimbangan berhalaman; tiap kartu
/// dapat dibuka/ditutup untuk melihat rincian (FR-04 AC-2). Read-only.
class TransaksiPenimbanganPage extends StatefulWidget {
  const TransaksiPenimbanganPage({super.key});

  @override
  State<TransaksiPenimbanganPage> createState() =>
      _TransaksiPenimbanganPageState();
}

class _TransaksiPenimbanganPageState extends State<TransaksiPenimbanganPage> {
  /// Id transaksi yang rinciannya sedang dibuka. Disimpan di sini agar tetap
  /// terbuka saat kartu keluar-masuk layar ketika menggulir.
  final Set<int> _terbuka = {};

  void _alihkan(int id) {
    setState(() {
      if (!_terbuka.remove(id)) _terbuka.add(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackAppBar(judul: AppStrings.menuTransaksi),
      body: ChangeNotifierProvider<PenimbanganState>(
        create: (context) =>
            buatPenimbanganState(context.read<PenimbanganRepository>())..muat(),
        child: DaftarBerhalaman<Halaman<Penimbangan>, Penimbangan>(
          kepala: (_) => const [],
          item: (penimbangan) => KartuPenimbangan(
            key: ValueKey(penimbangan.id),
            penimbangan: penimbangan,
            terbuka: _terbuka.contains(penimbangan.id),
            onTap: () => _alihkan(penimbangan.id),
          ),
          pesanKosong: AppStrings.penimbanganKosong,
        ),
      ),
      floatingActionButton: const TombolWhatsApp(),
    );
  }
}
