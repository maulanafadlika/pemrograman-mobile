import 'package:bank_sampah_nasabah/data/penimbangan_repository.dart';
import 'package:bank_sampah_nasabah/models/halaman.dart';
import 'package:bank_sampah_nasabah/models/penimbangan.dart';
import 'package:bank_sampah_nasabah/state/daftar_berhalaman_state.dart';

/// State Transaksi Penimbangan (S-05): daftar berhalaman tanpa data tambahan.
typedef PenimbanganState
    = DaftarBerhalamanState<Halaman<Penimbangan>, Penimbangan>;

PenimbanganState buatPenimbanganState(PenimbanganRepository repository) =>
    PenimbanganState(
      ambil: (halaman) => repository.ambilPenimbangan(halaman: halaman),
      halamanDari: (respons) => respons,
    );
