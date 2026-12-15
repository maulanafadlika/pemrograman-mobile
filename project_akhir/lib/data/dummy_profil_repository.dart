import 'dart:typed_data';

import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:pdf/widgets.dart' as pw;

/// Data contoh Profil (mockup Figma S-10) selama API belum tersedia.
class DummyProfilRepository implements ProfilRepository {
  DummyProfilRepository({this.jeda = const Duration(milliseconds: 600)});

  final Duration jeda;

  static const Map<String, dynamic> contohJson = {
    'data': {
      'nama': 'Budi Santoso',
      'id_member': 'M.001.1.2021',
      'kategori': 'UMUM',
      'email': 'budi@contoh.id',
      'no_telp': '0812-3456-7890',
      'alamat': 'Jl. Melati No. 10, RT 02/RW 05',
      'foto_url': null,
    },
  };

  @override
  Future<Profil> ambilProfil() async {
    await Future<void>.delayed(jeda);
    return Profil.fromJson(objekDari(contohJson['data']));
  }

  /// PDF contoh satu halaman; manual book asli dari server.
  @override
  Future<Uint8List> unduhManualBook() async {
    await Future<void>.delayed(jeda);
    final dokumen = pw.Document()
      ..addPage(
        pw.Page(
          build: (_) => pw.Center(
            child: pw.Text('Manual Book Nasabah (contoh)'),
          ),
        ),
      );
    return dokumen.save();
  }
}
