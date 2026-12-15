import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_theme.dart';
import 'package:bank_sampah_nasabah/data/dummy_auth_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_profil_repository.dart';
import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/pages/ganti_password_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

const _bukaLabel = 'buka';

/// Halaman asal dengan tombol yang membuka Ganti Password, agar kembali
/// ke halaman sebelumnya bisa diuji.
Future<void> _buka(WidgetTester tester) async {
  await tester.pumpWidget(
    Provider<ProfilRepository>.value(
      value: DummyProfilRepository(jeda: Duration.zero),
      child: MaterialApp(
        theme: AppTheme.light,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const GantiPasswordPage(),
                ),
              ),
              child: const Text(_bukaLabel),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text(_bukaLabel));
  await tester.pumpAndSettle();
}

Future<void> _isi(
    WidgetTester tester, String lama, String baru, String ulang) async {
  final field = find.byType(TextFormField);
  await tester.enterText(field.at(0), lama);
  await tester.enterText(field.at(1), baru);
  await tester.enterText(field.at(2), ulang);
  await tester.tap(find.text(AppStrings.simpan));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('tampilan sesuai S-11', (tester) async {
    await _buka(tester);

    expect(find.text(AppStrings.gantiPassword), findsOneWidget);
    expect(find.text(AppStrings.infoGantiPassword), findsOneWidget);
    expect(find.text(AppStrings.labelPasswordLama), findsOneWidget);
    expect(find.text(AppStrings.labelPasswordBaru), findsOneWidget);
    expect(find.text(AppStrings.labelKonfirmasiPassword), findsOneWidget);
    expect(find.byTooltip(AppStrings.tampilkanPassword), findsNWidgets(3));
  });

  testWidgets('validasi lokal: wajib diisi, minimal 5, konfirmasi',
      (tester) async {
    await _buka(tester);

    await tester.tap(find.text(AppStrings.simpan));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.wajibDiisi), findsNWidgets(3));

    await _isi(tester, 'rahasia', '1234', '9999');
    // Placeholder password baru juga "Minimal 5 karakter" (Figma S-11).
    expect(find.text(AppStrings.galatMinimalPassword), findsNWidgets(2));
    expect(find.text(AppStrings.galatKonfirmasiPassword), findsOneWidget);
  });

  testWidgets('password lama salah → pesan di field', (tester) async {
    await _buka(tester);

    await _isi(tester, 'keliru', 'baru123', 'baru123');

    expect(find.text(AppStrings.galatPasswordLama), findsOneWidget);
    expect(find.byType(GantiPasswordPage), findsOneWidget);
  });

  testWidgets('berhasil → SnackBar dan kembali', (tester) async {
    await _buka(tester);

    await _isi(tester, DummyAuthRepository.password, 'baru123', 'baru123');

    expect(find.byType(GantiPasswordPage), findsNothing);
    expect(find.text(AppStrings.passwordDiubah), findsOneWidget);
  });
}
