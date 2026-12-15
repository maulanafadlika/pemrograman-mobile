import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:flutter/foundation.dart';

/// Data akun nasabah (GET /profil, PRD 9; kolom sesuai profil web).
@immutable
class Profil {
  const Profil({
    required this.nama,
    required this.idMember,
    required this.kategori,
    required this.email,
    required this.noTelepon,
    required this.alamat,
    this.fotoUrl,
  });

  /// [json] = isi `data` respons /profil.
  factory Profil.fromJson(Map<String, dynamic> json) {
    return Profil(
      nama: teksDari(json['nama']),
      idMember: teksDari(json['id_member']),
      kategori: teksDari(json['kategori']),
      email: teksDari(json['email']),
      noTelepon: teksDari(json['no_telp']),
      alamat: teksDari(json['alamat']),
      fotoUrl: teksOpsionalDari(json['foto_url']),
    );
  }

  final String nama;
  final String idMember;

  /// UMUM, TK, BIMBEL, atau PT.
  final String kategori;
  final String email;
  final String noTelepon;
  final String alamat;

  /// Null = belum punya foto (tampil foto default web).
  final String? fotoUrl;

  /// Salinan dengan foto baru; null = foto dihapus.
  Profil denganFoto(String? fotoUrl) => Profil(
        nama: nama,
        idMember: idMember,
        kategori: kategori,
        email: email,
        noTelepon: noTelepon,
        alamat: alamat,
        fotoUrl: fotoUrl,
      );
}
