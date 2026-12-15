import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/data/beranda_repository.dart';
import 'package:bank_sampah_nasabah/pages/beranda_tab.dart';
import 'package:bank_sampah_nasabah/pages/kartu_tab.dart';
import 'package:bank_sampah_nasabah/pages/profil_page.dart';
import 'package:bank_sampah_nasabah/pages/riwayat_tab.dart';
import 'package:bank_sampah_nasabah/state/beranda_state.dart';
import 'package:bank_sampah_nasabah/widgets/app_drawer.dart';
import 'package:bank_sampah_nasabah/widgets/main_app_bar.dart';
import 'package:bank_sampah_nasabah/widgets/main_bottom_nav.dart';
import 'package:bank_sampah_nasabah/widgets/tombol_whatsapp.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Layar utama (/home): app bar, drawer, bottom nav 3 tab, tombol WhatsApp.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const int _tabBeranda = 0;
  static const int _tabRiwayat = 1;
  static const int _tabKartu = 2;

  int _tab = _tabBeranda;

  /// Tab dibangun (dan datanya dimuat) baru saat pertama kali dibuka, lalu
  /// dipertahankan agar posisi gulir dan data tidak hilang.
  final Set<int> _sudahDibuka = {_tabBeranda};

  void _pilihTab(int indeks) => setState(() {
        _tab = indeks;
        _sudahDibuka.add(indeks);
      });

  /// Buka Profil; "Lihat Kartu Anggota" di sana kembali ke tab Kartu.
  Future<void> _bukaProfil() async {
    final hasil = await Navigator.of(context).pushNamed(AppRoutes.profil);
    if (hasil == ProfilPage.hasilLihatKartu && mounted) _pilihTab(_tabKartu);
  }

  @override
  Widget build(BuildContext context) {
    // Data Beranda dimuat sekali per sesi dan bertahan saat pindah tab.
    return ChangeNotifierProvider(
      create: (context) =>
          BerandaState(context.read<BerandaRepository>())..muat(),
      child: _kerangka(context),
    );
  }

  Widget _kerangka(BuildContext context) {
    // Tombol kembali Android di tab Riwayat/Kartu → ke Beranda dulu.
    return PopScope(
      canPop: _tab == _tabBeranda,
      onPopInvokedWithResult: (sudahPop, _) {
        if (!sudahPop) _pilihTab(_tabBeranda);
      },
      child: Scaffold(
        appBar: MainAppBar(
          onFotoProfil: _bukaProfil,
        ),
        drawer: AppDrawer(
          berandaAktif: _tab == _tabBeranda,
          onBeranda: () => _pilihTab(_tabBeranda),
          onProfil: _bukaProfil,
        ),
        body: IndexedStack(
          index: _tab,
          children: [
            BerandaTab(
              onLihatRiwayat: () => _pilihTab(_tabRiwayat),
              onLihatProfil: _bukaProfil,
            ),
            if (_sudahDibuka.contains(_tabRiwayat))
              const RiwayatTab()
            else
              const SizedBox.shrink(),
            if (_sudahDibuka.contains(_tabKartu))
              const KartuTab()
            else
              const SizedBox.shrink(),
          ],
        ),
        bottomNavigationBar: MainBottomNav(indeks: _tab, onPilih: _pilihTab),
        floatingActionButton: const TombolWhatsApp(),
      ),
    );
  }
}
