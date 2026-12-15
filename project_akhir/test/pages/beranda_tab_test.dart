import 'package:bank_sampah_nasabah/config/app_strings.dart';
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
import 'package:bank_sampah_nasabah/main.dart';
import 'package:bank_sampah_nasabah/models/dashboard.dart';
import 'package:bank_sampah_nasabah/widgets/item_riwayat.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_jadwal.dart';
import 'package:bank_sampah_nasabah/widgets/main_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/beranda_repository_palsu.dart';

final Dashboard _contoh = Dashboard.fromJson(DummyBerandaRepository.contohJson);

/// Login lalu tampil di Beranda dengan [repo] sebagai sumber data.
Future<void> _bukaBeranda(WidgetTester tester, BerandaRepository repo) async {
  // Layar tinggi agar seluruh isi Beranda ter-render tanpa menggulir.
  tester.view.physicalSize = const Size(1080, 4000);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    BankSampahApp(
      authRepository: DummyAuthRepository(jeda: Duration.zero),
      berandaRepository: repo,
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

void main() {
  testWidgets('menampilkan saldo, kartu nasabah, fitur, riwayat, jadwal',
      (tester) async {
    await _bukaBeranda(tester, BerandaRepositoryPalsu([_contoh]));

    expect(find.text(AppStrings.sapaan), findsOneWidget);
    expect(find.text('Rp. 543.802'), findsOneWidget);
    expect(find.text(AppStrings.keteranganSaldo), findsOneWidget);
    expect(find.text('M.001.1.2021'), findsOneWidget);
    expect(find.text('UMUM'), findsOneWidget);
    expect(find.text(AppStrings.fiturUtama), findsOneWidget);
    expect(find.byType(ItemRiwayat), findsNWidgets(3));
    expect(find.text('+Rp. 25.000'), findsOneWidget);
    expect(find.text('Saldo Rp. 543.802'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ItemRiwayat),
        matching: find.text(AppStrings.jenisKonversi),
      ),
      findsOneWidget,
    );
    expect(find.byType(KartuJadwal), findsOneWidget);
    expect(find.text('Kamis, 12 November 2026'), findsOneWidget);
    expect(find.text(AppStrings.jadwalAkanDatang), findsOneWidget);
  });

  testWidgets('ikon mata menyembunyikan saldo dan diingat antar-tab',
      (tester) async {
    await _bukaBeranda(tester, BerandaRepositoryPalsu([_contoh]));

    await tester.tap(find.byTooltip(AppStrings.sembunyikanSaldo));
    await tester.pump();
    expect(find.text(AppStrings.saldoTersembunyi), findsOneWidget);
    expect(find.text('Rp. 543.802'), findsNothing);

    await tester.tap(find.text(AppStrings.tabKartu));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.tabBeranda));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.saldoTersembunyi), findsOneWidget);

    await tester.tap(find.byTooltip(AppStrings.tampilkanSaldo));
    await tester.pump();
    expect(find.text('Rp. 543.802'), findsOneWidget);
  });

  testWidgets('Lihat riwayat dan Lihat semua pindah ke tab Riwayat',
      (tester) async {
    await _bukaBeranda(tester, BerandaRepositoryPalsu([_contoh]));
    final labelRiwayat = find.descendant(
      of: find.byType(MainBottomNav),
      matching: find.text(AppStrings.tabRiwayat),
    );

    await tester.tap(find.text(AppStrings.lihatRiwayat));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.riwayatSaldo), findsOneWidget);
    expect(
        tester.widget<Text>(labelRiwayat).style?.fontWeight, FontWeight.w600);

    await tester.tap(find.text(AppStrings.tabBeranda));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.lihatSemua).first);
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.riwayatSaldo), findsOneWidget);
  });

  testWidgets('menu fitur dan Lihat Profil & Kartu membuka halamannya',
      (tester) async {
    await _bukaBeranda(tester, BerandaRepositoryPalsu([_contoh]));

    await tester.tap(find.text(AppStrings.menuPencairan));
    await tester.pumpAndSettle();
    expect(find.byTooltip(AppStrings.kembali), findsOneWidget);
    expect(find.text(AppStrings.menuPencairan), findsWidgets);
    await tester.tap(find.byTooltip(AppStrings.kembali));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.lihatProfilKartu));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.keluar), findsOneWidget);
  });

  testWidgets('galat: pesan + Coba lagi memuat ulang', (tester) async {
    final repo = BerandaRepositoryPalsu([galatJaringan, _contoh]);
    await _bukaBeranda(tester, repo);

    expect(find.text(galatJaringan.pesan), findsOneWidget);
    expect(find.text(AppStrings.fiturUtama), findsOneWidget);
    expect(find.byType(ItemRiwayat), findsNothing);

    await tester.tap(find.text(AppStrings.cobaLagi));
    await tester.pumpAndSettle();
    expect(find.text(galatJaringan.pesan), findsNothing);
    expect(find.text('Rp. 543.802'), findsOneWidget);
    expect(repo.dipanggil, 2);
  });

  testWidgets('riwayat dan jadwal kosong menampilkan pesan kosong',
      (tester) async {
    final kosong = Dashboard.fromJson(const {'nama': 'Budi', 'saldo': 0});
    await _bukaBeranda(tester, BerandaRepositoryPalsu([kosong]));

    expect(find.text('Rp. 0'), findsOneWidget);
    expect(find.text(AppStrings.riwayatKosong), findsOneWidget);
    expect(find.text(AppStrings.jadwalKosong), findsOneWidget);
  });

  testWidgets('pull-to-refresh gagal: data lama tetap, SnackBar galat',
      (tester) async {
    final repo = BerandaRepositoryPalsu([_contoh, galatJaringan]);
    await _bukaBeranda(tester, repo);

    // Tarikan harus melewati 1/4 tinggi layar (layar test 2000 tinggi).
    await tester.fling(
      find.text(AppStrings.sapaan),
      const Offset(0, 1000),
      1000,
    );
    await tester.pumpAndSettle();

    expect(repo.dipanggil, 2);
    expect(find.text('Rp. 543.802'), findsOneWidget);
    expect(find.widgetWithText(SnackBar, galatJaringan.pesan), findsOneWidget);
  });
}
