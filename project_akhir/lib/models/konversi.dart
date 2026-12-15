import 'package:bank_sampah_nasabah/models/halaman.dart';
import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/models/status_api.dart';
import 'package:bank_sampah_nasabah/utils/tanggal_api.dart';
import 'package:flutter/foundation.dart';

/// Satu pengajuan konversi saldo ke logam mulia (read-only).
@immutable
class Konversi {
  const Konversi({
    required this.id,
    required this.tanggal,
    required this.status,
    required this.nominal,
  });

  factory Konversi.fromJson(Map<String, dynamic> json) {
    return Konversi(
      id: bulatDari(json['id']),
      tanggal: parseTanggalApi(teksOpsionalDari(json['tanggal'])),
      status: StatusApi.fromJson(objekDari(json['status'])),
      nominal: bulatDari(json['nominal']),
    );
  }

  final int id;
  final DateTime? tanggal;

  /// 1 Menunggu Persetujuan · 2 Disetujui · 3 Sudah Diserahkan/Diterima ·
  /// 4 Ditolak (BRD 5.2).
  final StatusApi status;
  final int nominal;
}

/// Respons GET /konversi?page= (PRD 8.4).
@immutable
class RiwayatKonversi {
  const RiwayatKonversi({
    required this.saldo,
    required this.adaMenunggu,
    required this.halaman,
  });

  factory RiwayatKonversi.fromJson(Map<String, dynamic> json) {
    return RiwayatKonversi(
      saldo: bulatDari(json['saldo']),
      adaMenunggu: json['ada_menunggu'] == true,
      halaman: Halaman.fromJson(json, Konversi.fromJson),
    );
  }

  final int saldo;

  /// Ada pengajuan berstatus Menunggu Persetujuan (alert kuning).
  final bool adaMenunggu;
  final Halaman<Konversi> halaman;
}
