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
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Splash tampil lalu ke Login bila belum ada sesi',
      (WidgetTester tester) async {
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

    expect(find.text(AppStrings.memuat), findsOneWidget);
    expect(find.text(AppStrings.logoTeks), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text(AppStrings.memuat), findsNothing);
    expect(find.text(AppStrings.loginLabelIdentitas), findsOneWidget);
  });

  testWidgets('login berhasil langsung ke layar utama',
      (WidgetTester tester) async {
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

    expect(find.text(DummyAuthRepository.nasabah.nama), findsWidgets);
    expect(find.text(AppStrings.tabRiwayat), findsOneWidget);
  });
}
