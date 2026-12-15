import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_theme.dart';
import 'package:bank_sampah_nasabah/data/auth_repository.dart';
import 'package:bank_sampah_nasabah/data/beranda_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_auth_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_beranda_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_jadwal_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_kartu_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_konversi_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_pencairan_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_penimbangan_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_profil_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_riwayat_repository.dart';
import 'package:bank_sampah_nasabah/data/jadwal_repository.dart';
import 'package:bank_sampah_nasabah/data/kartu_repository.dart';
import 'package:bank_sampah_nasabah/data/konversi_repository.dart';
import 'package:bank_sampah_nasabah/data/pencairan_repository.dart';
import 'package:bank_sampah_nasabah/data/penimbangan_repository.dart';
import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/data/riwayat_repository.dart';
import 'package:bank_sampah_nasabah/pages/ganti_password_page.dart';
import 'package:bank_sampah_nasabah/pages/home_page.dart';
import 'package:bank_sampah_nasabah/pages/jadwal_page.dart';
import 'package:bank_sampah_nasabah/pages/konversi_page.dart';
import 'package:bank_sampah_nasabah/pages/pencairan_page.dart';
import 'package:bank_sampah_nasabah/pages/transaksi_penimbangan_page.dart';
import 'package:bank_sampah_nasabah/pages/login_page.dart';
import 'package:bank_sampah_nasabah/pages/profil_page.dart';
import 'package:bank_sampah_nasabah/pages/splash_page.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
import 'package:bank_sampah_nasabah/state/foto_profil_state.dart';
import 'package:bank_sampah_nasabah/state/privasi_saldo_state.dart';
import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting(localeId);
  runApp(
    BankSampahApp(
      authRepository: DummyAuthRepository(),
      berandaRepository: DummyBerandaRepository(),
      riwayatRepository: DummyRiwayatRepository(),
      kartuRepository: DummyKartuRepository(),
      konversiRepository: DummyKonversiRepository(),
      penimbanganRepository: DummyPenimbanganRepository(),
      pencairanRepository: DummyPencairanRepository(),
      jadwalRepository: DummyJadwalRepository(),
      profilRepository: DummyProfilRepository(),
    ),
  );
}

class BankSampahApp extends StatelessWidget {
  const BankSampahApp({
    super.key,
    required this.authRepository,
    required this.berandaRepository,
    required this.riwayatRepository,
    required this.kartuRepository,
    required this.konversiRepository,
    required this.penimbanganRepository,
    required this.pencairanRepository,
    required this.jadwalRepository,
    required this.profilRepository,
  });

  /// Repository dummy sekarang; versi API nanti tanpa mengubah UI.
  final AuthRepository authRepository;
  final BerandaRepository berandaRepository;
  final RiwayatRepository riwayatRepository;
  final KartuRepository kartuRepository;
  final KonversiRepository konversiRepository;
  final PenimbanganRepository penimbanganRepository;
  final PencairanRepository pencairanRepository;
  final JadwalRepository jadwalRepository;
  final ProfilRepository profilRepository;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<BerandaRepository>.value(value: berandaRepository),
        Provider<RiwayatRepository>.value(value: riwayatRepository),
        Provider<KartuRepository>.value(value: kartuRepository),
        Provider<KonversiRepository>.value(value: konversiRepository),
        Provider<PenimbanganRepository>.value(value: penimbanganRepository),
        Provider<PencairanRepository>.value(value: pencairanRepository),
        Provider<JadwalRepository>.value(value: jadwalRepository),
        Provider<ProfilRepository>.value(value: profilRepository),
        ChangeNotifierProvider(create: (_) => AuthState(authRepository)),
        ChangeNotifierProvider(create: (_) => PrivasiSaldoState()),
        ChangeNotifierProvider(create: (_) => FotoProfilState()),
      ],
      child: MaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (_) => const SplashPage(),
          AppRoutes.login: (_) => const LoginPage(),
          AppRoutes.home: (_) => const HomePage(),
          // SEMENTARA: diganti layar aslinya di langkah masing-masing.
          AppRoutes.konversi: (_) => const KonversiPage(),
          AppRoutes.transaksi: (_) => const TransaksiPenimbanganPage(),
          AppRoutes.pencairan: (_) => const PencairanPage(),
          AppRoutes.jadwal: (_) => const JadwalPage(),
          AppRoutes.profil: (_) => const ProfilPage(),
          AppRoutes.gantiPassword: (_) => const GantiPasswordPage(),
        },
      ),
    );
  }
}
