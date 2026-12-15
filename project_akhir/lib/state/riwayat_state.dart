import 'package:bank_sampah_nasabah/data/riwayat_repository.dart';
import 'package:bank_sampah_nasabah/models/mutasi_saldo.dart';
import 'package:bank_sampah_nasabah/models/riwayat_saldo.dart';
import 'package:bank_sampah_nasabah/state/daftar_berhalaman_state.dart';

/// State Riwayat Saldo (S-08): mutasi berhalaman + saldo aktif.
typedef RiwayatState = DaftarBerhalamanState<RiwayatSaldo, MutasiSaldo>;

RiwayatState buatRiwayatState(RiwayatRepository repository) => RiwayatState(
      ambil: (halaman) => repository.ambilRiwayat(halaman: halaman),
      halamanDari: (respons) => respons.halaman,
    );
