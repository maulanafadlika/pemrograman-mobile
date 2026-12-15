import 'package:intl/intl.dart';

/// Locale tampilan. Data tanggalnya harus dimuat dulu dengan
/// `initializeDateFormatting(localeId)` sebelum memakai format tanggal.
const String localeId = 'id_ID';

final NumberFormat _ribuan = NumberFormat('#,##0', localeId);
final NumberFormat _desimal = NumberFormat('#,##0.##', localeId);
final DateFormat _tanggal = DateFormat('d MMM y', localeId);
final DateFormat _tanggalJam = DateFormat('d MMM y, HH.mm', localeId);
final DateFormat _tanggalPanjang = DateFormat('EEEE, d MMMM y', localeId);
final DateFormat _bulanPendek = DateFormat('MMM', localeId);
final DateFormat _jam = DateFormat('HH.mm', localeId);

/// "Rp. 25.835"; nilai minus tetap ditampilkan apa adanya: "Rp. -5.000".
String formatRupiah(int nominal) => 'Rp. ${_ribuan.format(nominal)}';

/// Jumlah riwayat bertanda: masuk "+Rp. 25.000", keluar "-Rp. 25.000".
/// Tanda diambil dari arah transaksi, bukan dari nilai [jumlah].
String formatRupiahArah(int jumlah, {required bool masuk}) {
  final tanda = masuk ? '+' : '-';
  return '$tanda${formatRupiah(jumlah.abs())}';
}

/// "9 Nov 2026".
String formatTanggal(DateTime tanggal) => _tanggal.format(tanggal);

/// "9 Nov 2026, 15.40".
String formatTanggalJam(DateTime tanggal) => _tanggalJam.format(tanggal);

/// Tanggal jadwal: "Senin, 9 November 2026".
String formatTanggalPanjang(DateTime tanggal) =>
    _tanggalPanjang.format(tanggal);

/// Jam saja dengan zona waktu: "10.12 WIB" (waktu sudah WIB).
String formatJam(DateTime tanggal) => '${_jam.format(tanggal)} WIB';

/// Tanggal dan jam WIB: "7 Okt 2026 · 15.40 WIB".
String formatTanggalJamWib(DateTime tanggal) =>
    '${formatTanggal(tanggal)} · ${formatJam(tanggal)}';

/// Bulan singkat di kotak tanggal jadwal: "Nov".
String formatBulanPendek(DateTime tanggal) => _bulanPendek.format(tanggal);

/// "2,5 kg"; angka bulat tanpa koma: "3 kg".
String formatBerat(num berat, {String satuan = 'kg'}) =>
    '${_desimal.format(berat)} $satuan';
