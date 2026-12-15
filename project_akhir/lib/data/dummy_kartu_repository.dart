import 'package:bank_sampah_nasabah/data/kartu_repository.dart';
import 'package:bank_sampah_nasabah/models/kartu_anggota.dart';

/// Data contoh Kartu Anggota selama API Laravel belum tersedia.
class DummyKartuRepository implements KartuRepository {
  DummyKartuRepository({this.jeda = const Duration(milliseconds: 600)});

  final Duration jeda;

  static const Map<String, dynamic> contohJson = {
    'nama': 'Budi',
    'id_member': 'M.001.1.2021',
    'kategori': 'UMUM',
    'foto_url': null,
  };

  @override
  Future<KartuAnggota> ambilKartu() async {
    await Future<void>.delayed(jeda);
    return KartuAnggota.fromJson(contohJson);
  }
}
