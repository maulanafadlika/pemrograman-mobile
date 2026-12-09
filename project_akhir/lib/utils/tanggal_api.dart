/// Selisih WIB (Asia/Jakarta) terhadap UTC. Indonesia tidak memakai
/// daylight saving, jadi selisihnya tetap.
const Duration _offsetWib = Duration(hours: 7);

/// Tanggal dengan jam yang diikuti zona: "Z", "+07:00", atau "+0700".
final RegExp _adaZona = RegExp(r'T.*(Z|[+-]\d{2}(:?\d{2})?)$');

/// Mengubah tanggal ISO 8601 dari API menjadi jam dinding WIB.
///
/// Hasilnya DateTime berflag UTC yang field-nya (jam, tanggal) sudah berupa
/// waktu WIB, sehingga tampilan tidak bergeser mengikuti zona waktu perangkat.
/// - "2026-11-02T09:15:00+07:00" → 2 Nov 2026 09.15
/// - "2026-11-02T02:15:00Z"      → 2 Nov 2026 09.15
/// - "2026-11-12" (tanpa zona)   → dianggap sudah WIB
///
/// Mengembalikan null bila [nilai] null atau tidak valid.
DateTime? parseTanggalApi(String? nilai) {
  if (nilai == null) return null;
  final teks = nilai.trim();
  final hasil = DateTime.tryParse(teks);
  if (hasil == null) return null;

  if (_adaZona.hasMatch(teks)) {
    return hasil.toUtc().add(_offsetWib);
  }
  return DateTime.utc(
    hasil.year,
    hasil.month,
    hasil.day,
    hasil.hour,
    hasil.minute,
    hasil.second,
  );
}
