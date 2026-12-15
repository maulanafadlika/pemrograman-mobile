import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_theme.dart';
import 'package:bank_sampah_nasabah/data/dummy_penimbangan_repository.dart';
import 'package:bank_sampah_nasabah/data/penimbangan_repository.dart';
import 'package:bank_sampah_nasabah/models/halaman.dart';
import 'package:bank_sampah_nasabah/models/penimbangan.dart';
import 'package:bank_sampah_nasabah/pages/transaksi_penimbangan_page.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_penimbangan.dart';
import 'package:bank_sampah_nasabah/widgets/rincian_penimbangan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

class _RepoPalsu implements PenimbanganRepository {
  _RepoPalsu(this.hasil);

  final List<Object> hasil;
  int dipanggil = 0;

  @override
  Future<Halaman<Penimbangan>> ambilPenimbangan({required int halaman}) async {
    final berikut =
        hasil[dipanggil < hasil.length ? dipanggil : hasil.length - 1];
    dipanggil++;
    if (berikut is AppException) throw berikut;
    return berikut as Halaman<Penimbangan>;
  }
}

Halaman<Penimbangan> _halaman(List<Map<String, dynamic>> data) =>
    Halaman.fromJson({
      'data': data,
      'meta': {'current_page': 1, 'last_page': 1, 'total': data.length},
    }, Penimbangan.fromJson);

final Halaman<Penimbangan> _contoh = Halaman.fromJson(
  DummyPenimbanganRepository.contohJson,
  Penimbangan.fromJson,
);

Future<void> _buka(WidgetTester tester, PenimbanganRepository repo) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    Provider<PenimbanganRepository>.value(
      value: repo,
      child: MaterialApp(
        theme: AppTheme.light,
        home: const TransaksiPenimbanganPage(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('ringkasan tertutup; ketuk untuk buka dan tutup rincian',
      (tester) async {
    await _buka(tester, _RepoPalsu([_contoh]));

    expect(find.text(AppStrings.menuTransaksi), findsOneWidget);
    expect(find.byType(KartuPenimbangan), findsNWidgets(4));
    expect(find.text('2 Nov 2026'), findsOneWidget);
    expect(find.text('Selesai'), findsOneWidget);
    expect(find.text('Bagi Hasil Pengurus'), findsOneWidget);
    expect(find.text('Rp. 25.000'), findsOneWidget);
    expect(find.byType(RincianPenimbangan), findsNothing);

    await tester.tap(find.text('2 Nov 2026'));
    await tester.pumpAndSettle();

    expect(find.byType(RincianPenimbangan), findsOneWidget);
    expect(find.text(AppStrings.kolomKategori), findsOneWidget);
    expect(find.text('Botol PET'), findsOneWidget);
    expect(find.text('@ Rp. 4.000/kg'), findsNWidgets(2));
    expect(find.text('2,5 kg'), findsOneWidget);
    expect(find.text('Rp. 10.000'), findsOneWidget);
    expect(find.text('Rp. 30.000'), findsOneWidget);
    expect(find.text(AppStrings.jasaAngkut), findsOneWidget);
    expect(find.text('-Rp. 3.000'), findsOneWidget);
    expect(find.text('-Rp. 2.000'), findsOneWidget);
    expect(find.text(AppStrings.totalDiterima), findsOneWidget);
    // Total Diterima muncul di ringkasan dan di rincian.
    expect(find.text('Rp. 25.000'), findsNWidgets(2));

    await tester.tap(find.text('2 Nov 2026'));
    await tester.pumpAndSettle();
    expect(find.byType(RincianPenimbangan), findsNothing);
  });

  testWidgets('kategori PT: baris Jasa Angkut tidak tampil (BR-05)',
      (tester) async {
    final pt = _halaman([
      {
        'id': 1,
        'tanggal': '2026-11-02T09:15:00+07:00',
        'status': {'kode': 2, 'label': 'Selesai'},
        'total_diterima': 28000,
        'items': [],
        'total_sampah': 30000,
        'jasa_angkut': null,
        'residu_kebijakan': 2000,
      },
    ]);
    await _buka(tester, _RepoPalsu([pt]));
    await tester.tap(find.byType(KartuPenimbangan));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.totalSampah), findsOneWidget);
    expect(find.text(AppStrings.jasaAngkut), findsNothing);
    expect(find.text(AppStrings.residuKebijakan), findsOneWidget);
    // Tanpa item: tabel tidak ditampilkan.
    expect(find.text(AppStrings.kolomKategori), findsNothing);
  });

  testWidgets('kosong dan galat + Coba lagi', (tester) async {
    const galat = AppException(JenisGalat.jaringan, 'Tidak ada koneksi.');
    await _buka(tester, _RepoPalsu([galat, _halaman(const [])]));

    expect(find.text('Tidak ada koneksi.'), findsOneWidget);
    await tester.tap(find.text(AppStrings.cobaLagi));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.penimbanganKosong), findsOneWidget);
  });

  test('warna status penimbangan (PRD 5.5)', () {
    expect(warnaStatusPenimbangan(0), BadgeColors.yellow);
    expect(warnaStatusPenimbangan(1), BadgeColors.blue);
    expect(warnaStatusPenimbangan(2), BadgeColors.green);
    expect(warnaStatusPenimbangan(4), BadgeColors.orange);
    expect(warnaStatusPenimbangan(3), BadgeColors.gray);
  });
}
