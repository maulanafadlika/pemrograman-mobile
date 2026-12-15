import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_theme.dart';
import 'package:bank_sampah_nasabah/data/dummy_pencairan_repository.dart';
import 'package:bank_sampah_nasabah/data/pencairan_repository.dart';
import 'package:bank_sampah_nasabah/models/pencairan.dart';
import 'package:bank_sampah_nasabah/pages/pencairan_page.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/privasi_saldo_state.dart';
import 'package:bank_sampah_nasabah/widgets/item_pencairan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

class _RepoPalsu implements PencairanRepository {
  _RepoPalsu(this.hasil);

  final List<Object> hasil;
  int dipanggil = 0;

  @override
  Future<RiwayatPencairan> ambilPencairan({required int halaman}) async {
    final berikut =
        hasil[dipanggil < hasil.length ? dipanggil : hasil.length - 1];
    dipanggil++;
    if (berikut is AppException) throw berikut;
    return berikut as RiwayatPencairan;
  }
}

final RiwayatPencairan _contoh =
    RiwayatPencairan.fromJson(DummyPencairanRepository.contohJson);

Future<void> _buka(WidgetTester tester, PencairanRepository repo) async {
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<PencairanRepository>.value(value: repo),
        ChangeNotifierProvider(create: (_) => PrivasiSaldoState()),
      ],
      child: MaterialApp(theme: AppTheme.light, home: const PencairanPage()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('saldo, info, dan riwayat dengan status, metode, nominal',
      (tester) async {
    await _buka(tester, _RepoPalsu([_contoh]));

    expect(find.text(AppStrings.menuPencairan), findsOneWidget);
    expect(find.text('Rp. 543.802'), findsOneWidget);
    expect(find.text(AppStrings.infoPencairan), findsOneWidget);
    expect(find.text(AppStrings.riwayatPencairan), findsOneWidget);
    expect(find.byType(ItemPencairan), findsNWidgets(3));
    expect(find.text('7 Okt 2026 · 15.40 WIB'), findsOneWidget);
    expect(find.text(AppStrings.metodeTunai), findsNWidgets(2));
    expect(find.text(AppStrings.metodeTransfer), findsOneWidget);

    // Disetujui mengurangi saldo: minus merah; Ditolak tanpa tanda.
    final disetujui = tester.widget<Text>(find.text('-Rp. 98.140'));
    expect(disetujui.style?.color, AppColors.keluar);
    final ditolak = tester.widget<Text>(find.text('Rp. 200.000'));
    expect(ditolak.style?.color, AppColors.text);

    // Read-only: tidak ada tombol ajukan (FR-05 AC-2).
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('kosong; galat + Coba lagi', (tester) async {
    const galat = AppException(JenisGalat.jaringan, 'Tidak ada koneksi.');
    final kosong = RiwayatPencairan.fromJson(const {
      'saldo': 0,
      'data': [],
      'meta': {'current_page': 1, 'last_page': 1, 'total': 0},
    });
    await _buka(tester, _RepoPalsu([galat, kosong]));

    expect(find.text('Tidak ada koneksi.'), findsOneWidget);
    await tester.tap(find.text(AppStrings.cobaLagi));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.pencairanKosong), findsOneWidget);
  });
}
