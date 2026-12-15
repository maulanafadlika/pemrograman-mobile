import 'package:bank_sampah_nasabah/data/konversi_repository.dart';
import 'package:bank_sampah_nasabah/models/konversi.dart';
import 'package:bank_sampah_nasabah/state/daftar_berhalaman_state.dart';

/// State Konversi (S-04): riwayat konversi berhalaman + saldo aktif.
typedef KonversiState = DaftarBerhalamanState<RiwayatKonversi, Konversi>;

KonversiState buatKonversiState(KonversiRepository repository) => KonversiState(
      ambil: (halaman) => repository.ambilKonversi(halaman: halaman),
      halamanDari: (respons) => respons.halaman,
    );
