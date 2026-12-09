import 'package:bank_sampah_nasabah/utils/tanggal_api.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('parseTanggalApi', () {
    test('zona +07:00 tetap jam yang sama (WIB)', () {
      expect(
        parseTanggalApi('2026-11-02T09:15:00+07:00'),
        DateTime.utc(2026, 11, 2, 9, 15),
      );
    });

    test('zona UTC dikonversi ke WIB', () {
      expect(
        parseTanggalApi('2026-11-02T02:15:00Z'),
        DateTime.utc(2026, 11, 2, 9, 15),
      );
      expect(
        parseTanggalApi('2026-11-01T20:00:00.000000Z'),
        DateTime.utc(2026, 11, 2, 3),
      );
    });

    test('tanggal tanpa zona dianggap sudah WIB', () {
      expect(parseTanggalApi('2026-11-12'), DateTime.utc(2026, 11, 12));
      expect(
        parseTanggalApi('2026-11-12 15:40:00'),
        DateTime.utc(2026, 11, 12, 15, 40),
      );
    });

    test('null atau teks tidak valid menghasilkan null', () {
      expect(parseTanggalApi(null), isNull);
      expect(parseTanggalApi(''), isNull);
      expect(parseTanggalApi('bukan tanggal'), isNull);
    });
  });
}
