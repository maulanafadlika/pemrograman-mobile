import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_theme.dart';
import 'package:bank_sampah_nasabah/data/auth_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_auth_repository.dart';
import 'package:bank_sampah_nasabah/pages/home_page.dart';
import 'package:bank_sampah_nasabah/pages/login_page.dart';
import 'package:bank_sampah_nasabah/pages/splash_page.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting(localeId);
  runApp(BankSampahApp(authRepository: DummyAuthRepository()));
}

class BankSampahApp extends StatelessWidget {
  const BankSampahApp({super.key, required this.authRepository});

  /// DummyAuthRepository sekarang; ApiAuthRepository nanti.
  final AuthRepository authRepository;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthState(authRepository),
      child: MaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (_) => const SplashPage(),
          AppRoutes.login: (_) => const LoginPage(),
          AppRoutes.home: (_) => const HomePage(),
        },
      ),
    );
  }
}
