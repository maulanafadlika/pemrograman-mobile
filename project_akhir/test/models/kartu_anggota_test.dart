import 'package:bank_sampah_nasabah/data/dummy_kartu_repository.dart';
import 'package:bank_sampah_nasabah/models/kartu_anggota.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('KartuAnggota.fromJson membaca respons /kartu-anggota', () {
    final kartu = KartuAnggota.fromJson(const {
      'nama': 'Budi',
      'id_member': 'M.001.1.2021',
      'kategori': 'PT',
      'foto_url': 'https://contoh.id/foto.jpg',
    });

    expect(kartu.nama, 'Budi');
    expect(kartu.idMember, 'M.001.1.2021');
    expect(kartu.kategori, 'PT');
    expect(kartu.fotoUrl, 'https://contoh.id/foto.jpg');
  });

  test('field hilang tidak crash; foto kosong menjadi null', () {
    final kartu = KartuAnggota.fromJson(const {'foto_url': ''});

    expect(kartu.nama, '');
    expect(kartu.kategori, '');
    expect(kartu.fotoUrl, isNull);
  });

  test('data dummy sama dengan mockup', () {
    final kartu = KartuAnggota.fromJson(DummyKartuRepository.contohJson);

    expect(kartu.nama, 'Budi');
    expect(kartu.kategori, 'UMUM');
    expect(kartu.fotoUrl, isNull);
  });
}
