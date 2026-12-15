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
import 'package:bank_sampah_nasabah/widgets/kartu_anggota.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_bolak_balik.dart';
import 'package:bank_sampah_nasabah/widgets/main_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _bukaKartu(WidgetTester tester) async {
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
  await tester.tap(
    find.descendant(
      of: find.byType(MainBottomNav),
      matching: find.text(AppStrings.tabKartu),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('menampilkan kartu depan, petunjuk, dan tombol Unduh PDF',
      (tester) async {
    await _bukaKartu(tester);

    expect(find.text(AppStrings.kartuAnggota), findsOneWidget);
    final kartu = find.byType(KartuBolakBalik);
    expect(
      find.descendant(of: kartu, matching: find.byType(KartuAnggotaDepan)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: kartu, matching: find.text('M.001.1.2021')),
      findsOneWidget,
    );
    expect(find.text(AppStrings.ketukUntukMembalik), findsOneWidget);
    expect(find.text(AppStrings.unduhPdf), findsOneWidget);
    expect(find.text(AppStrings.keteranganPdf), findsOneWidget);
  });

  testWidgets('ketuk kartu membalik ke belakang lalu ke depan lagi',
      (tester) async {
    await _bukaKartu(tester);

    await tester.tap(find.byType(KartuBolakBalik));
    await tester.pumpAndSettle();
    expect(find.byType(KartuAnggotaBelakang), findsOneWidget);
    expect(find.byType(KartuAnggotaDepan), findsNothing);

    await tester.tap(find.byType(KartuBolakBalik));
    await tester.pumpAndSettle();
    expect(find.byType(KartuAnggotaDepan), findsOneWidget);
    expect(find.byType(KartuAnggotaBelakang), findsNothing);
  });
}
