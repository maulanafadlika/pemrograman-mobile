import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_theme.dart';
import 'package:bank_sampah_nasabah/data/dummy_konversi_repository.dart';
import 'package:bank_sampah_nasabah/data/konversi_repository.dart';
import 'package:bank_sampah_nasabah/models/konversi.dart';
import 'package:bank_sampah_nasabah/pages/konversi_page.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/privasi_saldo_state.dart';
import 'package:bank_sampah_nasabah/widgets/item_status.dart';
import 'package:bank_sampah_nasabah/widgets/kotak_peringatan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

class _RepoPalsu implements KonversiRepository {
  _RepoPalsu(this.hasil);

  final List<Object> hasil;
  int dipanggil = 0;

  @override
  Future<RiwayatKonversi> ambilKonversi({required int halaman}) async {
    final berikut =
        hasil[dipanggil < hasil.length ? dipanggil : hasil.length - 1];
    dipanggil++;
    if (berikut is AppException) throw berikut;
    return berikut as RiwayatKonversi;
  }
}

final RiwayatKonversi _contoh =
    RiwayatKonversi.fromJson(DummyKonversiRepository.contohJson);

Future<void> _buka(WidgetTester tester, KonversiRepository repo) async {
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<KonversiRepository>.value(value: repo),
        ChangeNotifierProvider(create: (_) => PrivasiSaldoState()),
      ],
      child: MaterialApp(theme: AppTheme.light, home: const KonversiPage()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('saldo, peringatan menunggu, dan riwayat berstatus',
      (tester) async {
    await _buka(tester, _RepoPalsu([_contoh]));

    expect(find.text(AppStrings.menuKonversi), findsOneWidget);
    expect(find.text(AppStrings.saldoAktif), findsOneWidget);
    expect(find.text('Rp. 543.802'), findsOneWidget);
    expect(find.text(AppStrings.konversiMenunggu), findsOneWidget);
    expect(find.text(AppStrings.riwayatKonversi), findsOneWidget);
    expect(find.byType(ItemStatus), findsNWidgets(4));
    expect(find.text('Menunggu Persetujuan'), findsOneWidget);
    expect(find.text('Sudah Diterima'), findsOneWidget);
    expect(find.text('Rp. 251.000'), findsOneWidget);
    expect(find.text('20 Okt 2026'), findsOneWidget);
    expect(find.text('10.12 WIB'), findsOneWidget);
    // Read-only: tidak ada tombol ajukan atau batal (FR-03 AC-2).
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('tanpa pengajuan menunggu: tidak ada peringatan; kosong',
      (tester) async {
    final kosong = RiwayatKonversi.fromJson(const {
      'saldo': 0,
      'ada_menunggu': false,
      'data': [],
      'meta': {'current_page': 1, 'last_page': 1, 'total': 0},
    });
    await _buka(tester, _RepoPalsu([kosong]));

    expect(find.byType(KotakPeringatan), findsNothing);
    expect(find.text(AppStrings.konversiKosong), findsOneWidget);
  });

  testWidgets('galat: pesan + Coba lagi', (tester) async {
    const galat = AppException(JenisGalat.jaringan, 'Tidak ada koneksi.');
    final repo = _RepoPalsu([galat, _contoh]);
    await _buka(tester, repo);

    expect(find.text('Tidak ada koneksi.'), findsOneWidget);
    await tester.tap(find.text(AppStrings.cobaLagi));
    await tester.pumpAndSettle();
    expect(find.byType(ItemStatus), findsNWidgets(4));
  });

  test('warna status pengajuan', () {
    expect(warnaStatusPengajuan(1).background, const Color(0xFFFEF9C3));
    expect(warnaStatusPengajuan(2), warnaStatusPengajuan(3));
    expect(warnaStatusPengajuan(4).text, const Color(0xFF991B1B));
    expect(warnaStatusPengajuan(9).border, const Color(0xFFE5E7EB));
  });
}
