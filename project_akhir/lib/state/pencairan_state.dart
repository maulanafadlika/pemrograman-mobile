import 'package:bank_sampah_nasabah/data/pencairan_repository.dart';
import 'package:bank_sampah_nasabah/models/pencairan.dart';
import 'package:bank_sampah_nasabah/state/daftar_berhalaman_state.dart';

/// State Pencairan Dana (S-06): riwayat pencairan berhalaman + saldo aktif.
typedef PencairanState = DaftarBerhalamanState<RiwayatPencairan, Pencairan>;

PencairanState buatPencairanState(PencairanRepository repository) =>
    PencairanState(
      ambil: (halaman) => repository.ambilPencairan(halaman: halaman),
      halamanDari: (respons) => respons.halaman,
    );
