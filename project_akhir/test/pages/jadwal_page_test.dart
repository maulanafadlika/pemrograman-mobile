import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_theme.dart';
import 'package:bank_sampah_nasabah/data/dummy_jadwal_repository.dart';
import 'package:bank_sampah_nasabah/data/jadwal_repository.dart';
import 'package:bank_sampah_nasabah/models/jadwal.dart';
import 'package:bank_sampah_nasabah/pages/jadwal_page.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/widgets/jadwal_kosong.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_jadwal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

class _RepoPalsu implements JadwalRepository {
  _RepoPalsu(this.hasil);

  final List<Object> hasil;
  int dipanggil = 0;

  @override
  Future<JadwalUmum> ambilJadwal() async {
    final berikut =
        hasil[dipanggil < hasil.length ? dipanggil : hasil.length - 1];
    dipanggil++;
    if (berikut is AppException) throw berikut;
    return berikut as JadwalUmum;
  }
}

Future<void> _buka(WidgetTester tester, JadwalRepository repo) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    Provider<JadwalRepository>.value(
      value: repo,
      child: MaterialApp(theme: AppTheme.light, home: const JadwalPage()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('satu kartu per seksi, seperti web', (tester) async {
    await _buka(
      tester,
      _RepoPalsu([JadwalUmum.fromJson(DummyJadwalRepository.contohJson)]),
    );

    expect(find.text(AppStrings.menuJadwal), findsOneWidget);
    expect(find.text(AppStrings.pengangkutanSampah), findsOneWidget);
    expect(find.text(AppStrings.konversiEmas), findsOneWidget);
    expect(find.byType(KartuJadwal), findsNWidgets(2));
    expect(find.text('Kamis, 12 November 2026'), findsOneWidget);
    expect(find.text('Sabtu, 21 November 2026'), findsOneWidget);
    expect(find.byType(JadwalKosong), findsNothing);
  });

  testWidgets('slot kosong: teks kosong per seksi (FR-06 AC-2)',
      (tester) async {
    final hanyaAngkut = JadwalUmum.fromJson(const {
      'data': {
        'angkut': {'tanggal': '2026-11-09', 'status': 'hari_ini'},
        'konversi': null,
      },
    });
    await _buka(tester, _RepoPalsu([hanyaAngkut]));

    expect(find.byType(KartuJadwal), findsOneWidget);
    expect(find.text(AppStrings.jadwalHariIni), findsOneWidget);
    expect(find.text(AppStrings.jadwalKonversiBelumTersedia), findsOneWidget);
    expect(find.text(AppStrings.jadwalBelumTersedia), findsNothing);
  });

  testWidgets('galat + Coba lagi', (tester) async {
    const galat = AppException(JenisGalat.jaringan, 'Tidak ada koneksi.');
    final kosong = JadwalUmum.fromJson(const {'data': {}});
    await _buka(tester, _RepoPalsu([galat, kosong]));

    expect(find.text('Tidak ada koneksi.'), findsOneWidget);
    await tester.tap(find.text(AppStrings.cobaLagi));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.jadwalBelumTersedia), findsOneWidget);
    expect(find.text(AppStrings.jadwalKonversiBelumTersedia), findsOneWidget);
  });
}
