import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_config.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/dummy_auth_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_beranda_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_jadwal_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_kartu_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_konversi_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_pencairan_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_penimbangan_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_profil_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_riwayat_repository.dart';
import 'package:bank_sampah_nasabah/main.dart';
import 'package:bank_sampah_nasabah/widgets/main_bottom_nav.dart';
import 'package:bank_sampah_nasabah/pages/profil_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Buka aplikasi dan login sampai layar utama.
Future<void> _masuk(WidgetTester tester) async {
  await tester.pumpWidget(
    BankSampahApp(
      authRepository: DummyAuthRepository(jeda: Duration.zero),
      berandaRepository: DummyBerandaRepository(jeda: Duration.zero),
      riwayatRepository: DummyRiwayatRepository(jeda: Duration.zero),
      kartuRepository: DummyKartuRepository(jeda: Duration.zero),
      konversiRepository: DummyKonversiRepository(jeda: Duration.zero),
      penimbanganRepository: DummyPenimbanganRepository(jeda: Duration.zero),
      pencairanRepository: DummyPencairanRepository(jeda: Duration.zero),
      jadwalRepository: DummyJadwalRepository(jeda: Duration.zero),
      profilRepository: DummyProfilRepository(jeda: Duration.zero),
    ),
  );
  await tester.pumpAndSettle();
  await tester.enterText(
    find.byType(TextFormField).first,
    DummyAuthRepository.emailNasabah,
  );
  await tester.enterText(
    find.byType(TextFormField).last,
    DummyAuthRepository.password,
  );
  await tester.tap(find.byType(FilledButton));
  await tester.pumpAndSettle();
}

Future<void> _bukaDrawer(WidgetTester tester) async {
  await tester.tap(find.byTooltip(AppStrings.bukaMenu));
  await tester.pumpAndSettle();
}

/// Label tab aktif berwarna hijau (Figma 9:721).
bool _tabAktif(WidgetTester tester, String label) {
  final labelTab = find.descendant(
    of: find.byType(MainBottomNav),
    matching: find.text(label),
  );
  return tester.widget<Text>(labelTab).style?.color == AppColors.primary;
}

void main() {
  testWidgets('layar utama: app bar, bottom nav, tombol WhatsApp',
      (tester) async {
    await _masuk(tester);

    expect(find.text(AppStrings.logoTeks), findsOneWidget);
    expect(find.byTooltip(AppStrings.menuProfil), findsOneWidget);
    expect(find.text(AppStrings.tabBeranda), findsOneWidget);
    expect(find.text(AppStrings.tabRiwayat), findsOneWidget);
    expect(find.text(AppStrings.tabKartu), findsOneWidget);
    expect(find.byTooltip(AppStrings.hubungiAdminWhatsApp), findsOneWidget);
    expect(find.text(DummyAuthRepository.nasabah.nama), findsWidgets);
  });

  testWidgets('bottom nav berpindah tab; tombol kembali ke Beranda dulu',
      (tester) async {
    await _masuk(tester);

    await tester.tap(find.text(AppStrings.tabRiwayat));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.riwayatSaldo), findsOneWidget);
    expect(_tabAktif(tester, AppStrings.tabRiwayat), isTrue);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(_tabAktif(tester, AppStrings.tabBeranda), isTrue);
    expect(find.text(DummyAuthRepository.nasabah.nama), findsWidgets);
  });

  testWidgets('drawer: isi sesuai desain, menu membuka halaman dengan ←',
      (tester) async {
    await _masuk(tester);
    await _bukaDrawer(tester);

    expect(find.text(AppStrings.namaBankSampah), findsOneWidget);
    expect(find.text(AppStrings.footerDrawer), findsOneWidget);
    for (final menu in [
      AppStrings.menuKonversi,
      AppStrings.menuTransaksi,
      AppStrings.menuPencairan,
      AppStrings.menuJadwal,
      AppStrings.menuProfil,
    ]) {
      expect(find.text(menu), findsOneWidget);
    }

    await tester.tap(find.text(AppStrings.menuKonversi));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.menuKonversi), findsWidgets);
    expect(find.text(AppStrings.tabRiwayat), findsNothing); // tanpa bottom nav

    await tester.tap(find.byTooltip(AppStrings.kembali));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.tabRiwayat), findsOneWidget);
  });

  testWidgets('drawer ditutup dengan tombol ×', (tester) async {
    await _masuk(tester);
    await _bukaDrawer(tester);

    await tester.tap(find.byTooltip(AppStrings.tutupMenu));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.namaBankSampah), findsNothing);
  });

  testWidgets('tombol WhatsApp membuka chat ke nomor admin', (tester) async {
    final dibuka = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/url_launcher'),
      (panggilan) async {
        dibuka.add((panggilan.arguments as Map)['url']);
        return true;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/url_launcher'),
        null,
      ),
    );
    await _masuk(tester);

    await tester.tap(find.byTooltip(AppStrings.hubungiAdminWhatsApp));
    await tester.pump();

    expect(dibuka, ['https://wa.me/${AppConfig.nomorWhatsAppAdmin}']);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('Profil → Lihat Kartu Anggota kembali ke tab Kartu',
      (tester) async {
    await _masuk(tester);
    await tester.tap(find.byTooltip(AppStrings.menuProfil));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.lihatKartuAnggota));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.lihatKartuAnggota), findsNothing);
    expect(find.text(AppStrings.unduhPdf), findsOneWidget);
  });

  testWidgets('foto profil → Profil; Keluar perlu konfirmasi lalu ke Login',
      (tester) async {
    await _masuk(tester);
    await tester.tap(find.byTooltip(AppStrings.menuProfil));
    await tester.pumpAndSettle();

    final tombolKeluar = find.widgetWithText(OutlinedButton, AppStrings.keluar);
    await tester.scrollUntilVisible(
      tombolKeluar,
      200,
      scrollable: find.descendant(
        of: find.byType(ProfilPage),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(tombolKeluar);
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.keluarKonfirmasi), findsOneWidget);

    await tester.tap(find.text(AppStrings.batal));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.keluarKonfirmasi), findsNothing);
    expect(find.byTooltip(AppStrings.kembali), findsOneWidget); // masih Profil

    await tester.tap(tombolKeluar);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, AppStrings.keluar));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.loginLabelIdentitas), findsOneWidget);

    // T-22: setelah logout, tombol kembali tidak membuka layar sebelumnya.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(DummyAuthRepository.nasabah.nama), findsNothing);
  });
}
