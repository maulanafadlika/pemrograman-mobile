import 'dart:typed_data';

import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_theme.dart';
import 'package:bank_sampah_nasabah/data/dummy_profil_repository.dart';
import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:bank_sampah_nasabah/pages/ganti_password_page.dart';
import 'package:bank_sampah_nasabah/pages/profil_page.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/services/pemilih_foto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

class _RepoPalsu implements ProfilRepository {
  _RepoPalsu(this.hasil);

  final List<Object> hasil;
  int dipanggil = 0;

  @override
  Future<Profil> ambilProfil() async {
    final berikut =
        hasil[dipanggil < hasil.length ? dipanggil : hasil.length - 1];
    dipanggil++;
    if (berikut is AppException) throw berikut;
    return berikut as Profil;
  }

  @override
  Future<String?> unggahFoto(FotoDipilih foto) async => null;

  @override
  Future<void> hapusFoto() async {}

  /// Gagal agar tidak menyentuh sistem berkas di test.
  @override
  Future<void> gantiPassword({
    required String passwordLama,
    required String passwordBaru,
    required String konfirmasi,
  }) async {}

  @override
  Future<Uint8List> unduhManualBook() async =>
      throw const AppException(JenisGalat.jaringan, 'Tidak ada koneksi.');
}

final Profil _contoh =
    Profil.fromJson(objekDari(DummyProfilRepository.contohJson['data']));

Future<void> _buka(WidgetTester tester, ProfilRepository repo) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    Provider<ProfilRepository>.value(
      value: repo,
      child: MaterialApp(
        theme: AppTheme.light,
        home: const ProfilPage(),
        routes: {
          AppRoutes.gantiPassword: (_) => const GantiPasswordPage(),
        },
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('informasi akun dan menu pengaturan', (tester) async {
    await _buka(tester, _RepoPalsu([_contoh]));

    expect(find.text('Budi Santoso'), findsOneWidget);
    expect(find.text('M.001.1.2021'), findsOneWidget);
    expect(find.text('UMUM'), findsOneWidget);
    expect(find.text('budi@contoh.id'), findsOneWidget);
    expect(find.text('0812-3456-7890'), findsOneWidget);
    expect(find.text(AppStrings.pengaturanAkun), findsOneWidget);
    expect(find.text(AppStrings.lihatKartuAnggota), findsOneWidget);
    expect(find.text(AppStrings.gantiFoto), findsOneWidget);
    expect(find.text(AppStrings.gantiPassword), findsOneWidget);
    expect(find.text(AppStrings.unduhManualBook), findsOneWidget);
    expect(find.text(AppStrings.keluar), findsOneWidget);
    // Belum punya foto → Hapus Foto tidak tampil (PRD S-10).
    expect(find.text(AppStrings.hapusFoto), findsNothing);
  });

  testWidgets('punya foto → Hapus Foto tampil', (tester) async {
    const berfoto = Profil(
      nama: 'Budi',
      idMember: 'M.001.1.2021',
      kategori: 'UMUM',
      email: '',
      noTelepon: '',
      alamat: '',
      fotoUrl: 'https://contoh.id/foto.jpg',
    );
    await _buka(tester, _RepoPalsu([berfoto]));

    expect(find.text(AppStrings.hapusFoto), findsOneWidget);
    // Isian kosong tampil "-".
    expect(find.text(AppStrings.tanpaTanggal), findsNWidgets(3));
  });

  testWidgets('unduh manual book gagal → SnackBar galat', (tester) async {
    await _buka(tester, _RepoPalsu([_contoh]));

    await tester.tap(find.text(AppStrings.unduhManualBook));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.galatUnduhManualBook), findsOneWidget);
  });

  testWidgets('galat + Coba lagi; Keluar tetap ada', (tester) async {
    const galat = AppException(JenisGalat.jaringan, 'Tidak ada koneksi.');
    await _buka(tester, _RepoPalsu([galat, _contoh]));

    expect(find.text('Tidak ada koneksi.'), findsOneWidget);
    expect(find.text(AppStrings.keluar), findsOneWidget);
    await tester.tap(find.text(AppStrings.cobaLagi));
    await tester.pumpAndSettle();
    expect(find.text('Budi Santoso'), findsOneWidget);
  });

  testWidgets('Ganti Foto membuka bottom sheet; Batal menutupnya',
      (tester) async {
    await _buka(tester, _RepoPalsu([_contoh]));

    await tester.tap(find.text(AppStrings.gantiFoto));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.keteranganFoto), findsOneWidget);
    expect(find.text(AppStrings.pilihDariGaleri), findsOneWidget);

    await tester.tap(find.text(AppStrings.batal));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.keteranganFoto), findsNothing);
  });

  testWidgets('Hapus Foto perlu konfirmasi lalu barisnya hilang',
      (tester) async {
    await _buka(
      tester,
      _RepoPalsu([_contoh.denganFoto('https://contoh.id/foto.jpg')]),
    );

    await tester.tap(find.text(AppStrings.hapusFoto));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.hapusFotoKonfirmasi), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, AppStrings.hapus));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.fotoDihapus), findsOneWidget);
    expect(find.text(AppStrings.hapusFoto), findsNothing);
  });

  testWidgets('Ganti Password membuka layar S-11', (tester) async {
    await _buka(tester, _RepoPalsu([_contoh]));

    await tester.tap(find.text(AppStrings.gantiPassword));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.infoGantiPassword), findsOneWidget);
  });
}
