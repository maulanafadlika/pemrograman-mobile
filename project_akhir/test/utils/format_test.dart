import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() => initializeDateFormatting(localeId));

  group('formatRupiah', () {
    test('memakai titik ribuan dan awalan "Rp. "', () {
      expect(formatRupiah(25835), 'Rp. 25.835');
      expect(formatRupiah(1250000), 'Rp. 1.250.000');
      expect(formatRupiah(0), 'Rp. 0');
    });

    test('nilai minus ditampilkan apa adanya', () {
      expect(formatRupiah(-5000), 'Rp. -5.000');
    });
  });

  group('formatRupiahArah', () {
    test('masuk diberi "+", keluar diberi "-"', () {
      expect(formatRupiahArah(25000, masuk: true), '+Rp. 25.000');
      expect(formatRupiahArah(98140, masuk: false), '-Rp. 98.140');
    });

    test('tanda mengikuti arah, bukan tanda nilai', () {
      expect(formatRupiahArah(-3000, masuk: false), '-Rp. 3.000');
    });
  });

  group('format tanggal', () {
    final tanggal = DateTime.utc(2026, 11, 9, 15, 40);

    test('tanggal singkat', () {
      expect(formatTanggal(tanggal), '9 Nov 2026');
      expect(formatTanggal(DateTime.utc(2026, 5, 1)), '1 Mei 2026');
    });

    test('tanggal dan jam memakai titik', () {
      expect(formatTanggalJam(tanggal), '9 Nov 2026, 15.40');
      expect(formatTanggalJam(DateTime.utc(2026, 1, 2, 8, 5)),
          '2 Jan 2026, 08.05');
    });

    test('tanggal panjang untuk jadwal', () {
      expect(formatTanggalPanjang(tanggal), 'Senin, 9 November 2026');
      expect(formatTanggalPanjang(DateTime.utc(2026, 11, 12)),
          'Kamis, 12 November 2026');
    });
  });

  test('formatTanggalJamWib', () {
    expect(
      formatTanggalJamWib(DateTime(2026, 10, 7, 15, 40)),
      '7 Okt 2026 · 15.40 WIB',
    );
  });

  test('formatJam dengan zona WIB', () {
    expect(formatJam(DateTime(2026, 10, 20, 10, 12)), '10.12 WIB');
    expect(formatJam(DateTime(2026, 7, 2, 9, 5)), '09.05 WIB');
  });

  test('formatBulanPendek untuk kotak tanggal jadwal', () {
    expect(formatBulanPendek(DateTime(2026, 11, 12)), 'Nov');
  });

  group('formatBerat', () {
    test('memakai koma desimal dan satuan kg', () {
      expect(formatBerat(2.5), '2,5 kg');
      expect(formatBerat(3), '3 kg');
      expect(formatBerat(1250.75), '1.250,75 kg');
    });

    test('satuan bisa diganti', () {
      expect(formatBerat(4, satuan: 'pcs'), '4 pcs');
    });
  });
}
