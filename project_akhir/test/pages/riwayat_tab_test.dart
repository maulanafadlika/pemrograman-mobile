import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/dummy_auth_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_beranda_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_jadwal_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_kartu_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_konversi_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_pencairan_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_penimbangan_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_profil_repository.dart';
import 'package:bank_sampah_nasabah/data/riwayat_repository.dart';
import 'package:bank_sampah_nasabah/main.dart';
import 'package:bank_sampah_nasabah/models/riwayat_saldo.dart';
import 'package:bank_sampah_nasabah/widgets/item_riwayat.dart';
import 'package:bank_sampah_nasabah/widgets/main_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/beranda_repository_palsu.dart' show galatJaringan;
import '../support/riwayat_repository_palsu.dart';

final RiwayatSaldo _satu = halamanContoh(halaman: 1, halamanTerakhir: 2);
final RiwayatSaldo _dua =
    halamanContoh(halaman: 2, halamanTerakhir: 2, jumlah: 9);

/// Login lalu buka tab Riwayat dengan [repo] sebagai sumber data.
Future<void> _bukaRiwayat(WidgetTester tester, RiwayatRepository repo) async {
  await tester.pumpWidget(
    BankSampahApp(
      authRepository: DummyAuthRepository(jeda: Duration.zero),
      berandaRepository: DummyBerandaRepository(jeda: Duration.zero),
      riwayatRepository: repo,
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
      matching: find.text(AppStrings.tabRiwayat),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _gulirKeBawah(WidgetTester tester) async {
  await tester.drag(find.byType(ListView).last, const Offset(0, -5000));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('belum dibuka: riwayat belum dimuat', (tester) async {
    final repo = RiwayatRepositoryPalsu([_satu]);
    await tester.pumpWidget(
      BankSampahApp(
        authRepository: DummyAuthRepository(jeda: Duration.zero),
        berandaRepository: DummyBerandaRepository(jeda: Duration.zero),
        riwayatRepository: repo,
        kartuRepository: DummyKartuRepository(jeda: Duration.zero),
        konversiRepository: DummyKonversiRepository(jeda: Duration.zero),
        penimbanganRepository: DummyPenimbanganRepository(jeda: Duration.zero),
        pencairanRepository: DummyPencairanRepository(jeda: Duration.zero),
        jadwalRepository: DummyJadwalRepository(jeda: Duration.zero),
        profilRepository: DummyProfilRepository(jeda: Duration.zero),
      ),
    );
    await tester.pumpAndSettle();

    expect(repo.halamanDiminta, isEmpty);
  });

  testWidgets('judul, jumlah transaksi, saldo aktif, item lengkap',
      (tester) async {
    await _bukaRiwayat(tester, RiwayatRepositoryPalsu([_satu]));

    expect(find.text(AppStrings.riwayatSaldo), findsOneWidget);
    expect(find.text('24 transaksi'), findsOneWidget);
    expect(find.text(AppStrings.saldoAktif), findsOneWidget);
    expect(find.text('Rp. 543.802'), findsOneWidget);
    expect(find.text('Item 1-0'), findsOneWidget);
    expect(find.text('2 Nov 2026, 09.15'), findsWidgets);
  });

  testWidgets('T-13: menggulir ke bawah memuat halaman 2', (tester) async {
    final repo = RiwayatRepositoryPalsu([_satu, _dua]);
    await _bukaRiwayat(tester, repo);

    await _gulirKeBawah(tester);
    expect(repo.halamanDiminta, [1, 2]);

    // Daftar bertambah panjang; gulir lagi ke item terakhir halaman 2.
    await _gulirKeBawah(tester);
    expect(find.text('Item 2-8'), findsOneWidget);
    expect(repo.halamanDiminta, [1, 2]);
    expect(find.text(AppStrings.memuatLebihBanyak), findsNothing);
  });

  testWidgets('galat halaman 2: pesan + Coba lagi di bawah daftar',
      (tester) async {
    final repo = RiwayatRepositoryPalsu([_satu, galatJaringan, _dua]);
    await _bukaRiwayat(tester, repo);

    await _gulirKeBawah(tester);
    expect(find.text(galatJaringan.pesan), findsOneWidget);
    expect(find.text('Item 1-14'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, AppStrings.cobaLagi));
    await tester.pumpAndSettle();
    await _gulirKeBawah(tester);
    expect(find.text('Item 2-8'), findsOneWidget);
    expect(repo.halamanDiminta, [1, 2, 2]);
  });

  testWidgets('galat halaman pertama: Coba lagi memuat ulang', (tester) async {
    final repo = RiwayatRepositoryPalsu([galatJaringan, _satu]);
    await _bukaRiwayat(tester, repo);

    expect(find.text(galatJaringan.pesan), findsOneWidget);
    await tester.tap(find.text(AppStrings.cobaLagi));
    await tester.pumpAndSettle();
    expect(find.text('Item 1-0'), findsOneWidget);
  });

  testWidgets('kosong: "Belum ada riwayat."', (tester) async {
    final kosong = halamanContoh(
      halaman: 1,
      halamanTerakhir: 1,
      jumlah: 0,
      total: 0,
    );
    await _bukaRiwayat(tester, RiwayatRepositoryPalsu([kosong]));

    expect(find.text(AppStrings.riwayatKosong), findsOneWidget);
    expect(find.text('0 transaksi'), findsOneWidget);
    expect(find.byType(ItemRiwayat), findsNothing);
  });

  testWidgets('sembunyikan saldo berlaku juga di Beranda', (tester) async {
    await _bukaRiwayat(tester, RiwayatRepositoryPalsu([_satu]));

    await tester.tap(find.byTooltip(AppStrings.sembunyikanSaldo));
    await tester.pump();
    expect(find.text(AppStrings.saldoTersembunyi), findsOneWidget);

    await tester.tap(find.text(AppStrings.tabBeranda));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.saldoTersembunyi), findsOneWidget);
    expect(find.byTooltip(AppStrings.tampilkanSaldo), findsOneWidget);
  });
}
