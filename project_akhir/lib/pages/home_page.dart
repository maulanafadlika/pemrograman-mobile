import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/pages/sementara_page.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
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

  int _tab = _tabBeranda;

  void _pilihTab(int indeks) => setState(() => _tab = indeks);

  @override
  Widget build(BuildContext context) {
    // Tombol kembali Android di tab Riwayat/Kartu → ke Beranda dulu.
    return PopScope(
      canPop: _tab == _tabBeranda,
      onPopInvokedWithResult: (sudahPop, _) {
        if (!sudahPop) _pilihTab(_tabBeranda);
      },
      child: Scaffold(
        appBar: MainAppBar(
          onFotoProfil: () => Navigator.of(context).pushNamed(AppRoutes.profil),
        ),
        drawer: AppDrawer(
          berandaAktif: _tab == _tabBeranda,
          onBeranda: () => _pilihTab(_tabBeranda),
        ),
        body: IndexedStack(
          index: _tab,
          children: const [
            _TabBeranda(),
            KontenSementara(judul: AppStrings.tabRiwayat),
            KontenSementara(judul: AppStrings.tabKartu),
          ],
        ),
        bottomNavigationBar: MainBottomNav(indeks: _tab, onPilih: _pilihTab),
        floatingActionButton: const TombolWhatsApp(),
      ),
    );
  }
}

/// SEMENTARA: baru sapaan; isi Beranda (S-03) dibuat di langkah Beranda.
class _TabBeranda extends StatelessWidget {
  const _TabBeranda();

  @override
  Widget build(BuildContext context) {
    final nama = context.select<AuthState, String>(
      (auth) => auth.nasabah?.nama ?? '',
    );
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text(AppStrings.sapaan, style: AppTextStyles.teksKecil),
        Text(nama, style: AppTextStyles.judulHalaman),
      ],
    );
  }
}
