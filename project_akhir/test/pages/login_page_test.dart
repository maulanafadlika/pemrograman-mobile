import 'package:bank_sampah_nasabah/config/app_config.dart';
import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_theme.dart';
import 'package:bank_sampah_nasabah/data/dummy_auth_repository.dart';
import 'package:bank_sampah_nasabah/pages/login_page.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

const _penandaBeranda = 'HALAMAN BERANDA';

Future<void> _bukaLogin(WidgetTester tester) async {
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => AuthState(DummyAuthRepository(jeda: Duration.zero)),
      child: MaterialApp(
        theme: AppTheme.light,
        home: const LoginPage(),
        routes: {
          AppRoutes.home: (_) => const Scaffold(body: Text(_penandaBeranda)),
        },
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _isi(
    WidgetTester tester, String identitas, String password) async {
  await tester.enterText(find.byType(TextFormField).first, identitas);
  await tester.enterText(find.byType(TextFormField).last, password);
}

Future<void> _tekanMasuk(WidgetTester tester) async {
  await tester.tap(find.byType(FilledButton));
  await tester.pumpAndSettle();
}

bool _passwordTersembunyi(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField).last).obscureText;

void main() {
  testWidgets('menampilkan isi layar sesuai desain', (tester) async {
    await _bukaLogin(tester);

    expect(find.text(AppStrings.logoTeks), findsOneWidget);
    expect(find.text(AppStrings.loginJudul), findsNWidgets(2)); // judul+tombol
    expect(find.text(AppStrings.loginKeterangan), findsOneWidget);
    expect(find.text(AppStrings.loginLabelIdentitas), findsOneWidget);
    expect(find.text(AppStrings.loginLabelPassword), findsOneWidget);
    expect(
      find.textContaining(AppStrings.loginHubungiAdmin, findRichText: true),
      findsOneWidget,
    );
    expect(_passwordTersembunyi(tester), isTrue);
  });

  testWidgets('isian kosong → "Wajib diisi" di kedua field', (tester) async {
    await _bukaLogin(tester);
    await _tekanMasuk(tester);

    expect(find.text(AppStrings.wajibDiisi), findsNWidgets(2));
    expect(find.text(_penandaBeranda), findsNothing);
  });

  testWidgets('password salah → pesan galat, tetap di Login', (tester) async {
    await _bukaLogin(tester);
    await _isi(tester, DummyAuthRepository.emailNasabah, 'salah');
    await _tekanMasuk(tester);

    expect(find.text(AppStrings.galatKredensialSalah), findsOneWidget);
    expect(find.text(_penandaBeranda), findsNothing);
  });

  testWidgets('pesan galat hilang saat isian diubah', (tester) async {
    await _bukaLogin(tester);
    await _isi(tester, DummyAuthRepository.emailNasabah, 'salah');
    await _tekanMasuk(tester);
    await tester.enterText(find.byType(TextFormField).last, 'salah2');
    await tester.pump();

    expect(find.text(AppStrings.galatKredensialSalah), findsNothing);
  });

  testWidgets('akun admin ditolak dengan pesan', (tester) async {
    await _bukaLogin(tester);
    await _isi(
      tester,
      DummyAuthRepository.emailAdmin,
      DummyAuthRepository.password,
    );
    await _tekanMasuk(tester);

    expect(find.text(AppStrings.galatBukanNasabah), findsOneWidget);
    expect(find.text(_penandaBeranda), findsNothing);
  });

  testWidgets('login dengan ID member berhasil → Beranda', (tester) async {
    await _bukaLogin(tester);
    await _isi(tester, 'M.001.1.2021', DummyAuthRepository.password);
    await _tekanMasuk(tester);

    expect(find.text(_penandaBeranda), findsOneWidget);
  });

  testWidgets('ikon mata menampilkan dan menyembunyikan password',
      (tester) async {
    await _bukaLogin(tester);

    await tester.tap(find.byTooltip(AppStrings.tampilkanPassword));
    await tester.pump();
    expect(_passwordTersembunyi(tester), isFalse);

    await tester.tap(find.byTooltip(AppStrings.sembunyikanPassword));
    await tester.pump();
    expect(_passwordTersembunyi(tester), isTrue);
  });

  testWidgets('"Hubungi admin bank sampah" membuka WhatsApp admin',
      (tester) async {
    const saluran = MethodChannel('plugins.flutter.io/url_launcher');
    final dibuka = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      saluran,
      (panggilan) async {
        dibuka.add((panggilan.arguments as Map)['url']);
        return true;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(saluran, null),
    );
    await _bukaLogin(tester);

    await tester.tap(find.text(AppStrings.loginHubungiAdmin));
    await tester.pump();

    expect(dibuka, ['https://wa.me/${AppConfig.nomorWhatsAppAdmin}']);
  });

  testWidgets('WhatsApp tidak bisa dibuka → pesan galat', (tester) async {
    const saluran = MethodChannel('plugins.flutter.io/url_launcher');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      saluran,
      (_) async => false,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(saluran, null),
    );
    await _bukaLogin(tester);

    await tester.tap(find.text(AppStrings.loginHubungiAdmin));
    await tester.pump();

    expect(find.text(AppStrings.galatWhatsAppGagal), findsOneWidget);
  });
}
