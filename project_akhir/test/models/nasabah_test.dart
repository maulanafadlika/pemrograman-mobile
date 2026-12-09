import 'package:bank_sampah_nasabah/models/nasabah.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Nasabah.fromJson', () {
    test('membaca respons user dari POST /login (PRD 8.4)', () {
      final nasabah = Nasabah.fromJson(const {
        'nama': 'Budi',
        'id_member': 'M.001.1.2021',
      });

      expect(nasabah.nama, 'Budi');
      expect(nasabah.idMember, 'M.001.1.2021');
    });

    test('field hilang atau null menjadi teks kosong', () {
      final nasabah = Nasabah.fromJson(const {'nama': null});

      expect(nasabah.nama, '');
      expect(nasabah.idMember, '');
    });

    test('field bertipe lain tidak membuat crash', () {
      final nasabah = Nasabah.fromJson(const {'nama': 123, 'id_member': 7});

      expect(nasabah.nama, '123');
      expect(nasabah.idMember, '7');
    });
  });

  test('dua Nasabah dengan data sama dianggap sama', () {
    const a = Nasabah(nama: 'Budi', idMember: 'M.001.1.2021');
    const b = Nasabah(nama: 'Budi', idMember: 'M.001.1.2021');

    expect(a, b);
    expect(a.hashCode, b.hashCode);
  });
}
