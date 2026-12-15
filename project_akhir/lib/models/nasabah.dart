import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:flutter/foundation.dart';

/// Nasabah yang sedang login (respons `user` dari POST /login).
@immutable
class Nasabah {
  const Nasabah({required this.nama, required this.idMember});

  /// Null-safe: field yang hilang atau bertipe lain tidak membuat crash.
  factory Nasabah.fromJson(Map<String, dynamic> json) {
    return Nasabah(
      nama: teksDari(json['nama']),
      idMember: teksDari(json['id_member']),
    );
  }

  final String nama;

  /// Nomor anggota, mis. "M.001.1.2021".
  final String idMember;

  @override
  bool operator ==(Object other) =>
      other is Nasabah && other.nama == nama && other.idMember == idMember;

  @override
  int get hashCode => Object.hash(nama, idMember);

  @override
  String toString() => 'Nasabah($nama, $idMember)';
}
