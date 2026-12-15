import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:flutter/foundation.dart';

/// Data kartu anggota (GET /kartu-anggota, PRD 9).
@immutable
class KartuAnggota {
  const KartuAnggota({
    required this.nama,
    required this.idMember,
    required this.kategori,
    this.fotoUrl,
  });

  factory KartuAnggota.fromJson(Map<String, dynamic> json) {
    return KartuAnggota(
      nama: teksDari(json['nama']),
      idMember: teksDari(json['id_member']),
      kategori: teksDari(json['kategori']),
      fotoUrl: teksOpsionalDari(json['foto_url']),
    );
  }

  final String nama;
  final String idMember;

  /// UMUM, TK, BIMBEL, atau PT.
  final String kategori;
  final String? fotoUrl;
}
