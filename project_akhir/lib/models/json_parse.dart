/// Pembacaan field JSON yang null-safe: nilai hilang atau bertipe lain tidak
/// membuat crash, melainkan diganti nilai bawaan.
library;

/// Teks; null → [bawaan].
String teksDari(Object? nilai, {String bawaan = ''}) =>
    nilai?.toString() ?? bawaan;

/// Teks opsional; null atau kosong → null.
String? teksOpsionalDari(Object? nilai) {
  final teks = nilai?.toString().trim();
  return (teks == null || teks.isEmpty) ? null : teks;
}

/// Bilangan bulat (nominal rupiah). Desimal dibulatkan; teks angka dibaca.
int bulatDari(Object? nilai) => switch (nilai) {
      int n => n,
      num n => n.round(),
      String s => num.tryParse(s)?.round() ?? 0,
      _ => 0,
    };

/// Bilangan desimal (berat kg); teks angka dibaca; selain itu 0.
double desimalDari(Object? nilai) => switch (nilai) {
      num n => n.toDouble(),
      String s => double.tryParse(s) ?? 0,
      _ => 0,
    };

/// Objek JSON; selain Map → map kosong.
Map<String, dynamic> objekDari(Object? nilai) =>
    nilai is Map<String, dynamic> ? nilai : const {};

/// Daftar objek JSON; elemen yang bukan objek dilewati.
List<T> daftarDari<T>(
  Object? nilai,
  T Function(Map<String, dynamic> json) buat,
) {
  if (nilai is! List) return List.unmodifiable(const []);
  return List.unmodifiable(
    nilai.whereType<Map<String, dynamic>>().map(buat),
  );
}
