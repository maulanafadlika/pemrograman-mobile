import 'package:bank_sampah_nasabah/data/dummy_profil_repository.dart';
import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Profil.fromJson membaca data /profil', () {
    final profil = Profil.fromJson(
      objekDari(DummyProfilRepository.contohJson['data']),
    );

    expect(profil.nama, 'Budi Santoso');
    expect(profil.idMember, 'M.001.1.2021');
    expect(profil.kategori, 'UMUM');
    expect(profil.email, 'budi@contoh.id');
    expect(profil.noTelepon, '0812-3456-7890');
    expect(profil.alamat, 'Jl. Melati No. 10, RT 02/RW 05');
    expect(profil.fotoUrl, isNull);
  });

  test('field hilang tidak crash; foto kosong dianggap tidak ada', () {
    final profil = Profil.fromJson(const {'foto_url': '  '});
    expect(profil.nama, '');
    expect(profil.email, '');
    expect(profil.fotoUrl, isNull);
    expect(
      Profil.fromJson(const {'foto_url': 'https://contoh.id/f.jpg'}).fotoUrl,
      'https://contoh.id/f.jpg',
    );
  });

  test('dummy: manual book = PDF nasabah dari aset', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final isi =
        await DummyProfilRepository(jeda: Duration.zero).unduhManualBook();
    // Berkas PDF diawali "%PDF-".
    expect(String.fromCharCodes(isi.take(5)), '%PDF-');
    expect(isi.length, greaterThan(1000000));
  });
}
