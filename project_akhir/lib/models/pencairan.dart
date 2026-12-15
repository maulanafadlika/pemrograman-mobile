import 'package:bank_sampah_nasabah/models/halaman.dart';
import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/models/status_api.dart';
import 'package:bank_sampah_nasabah/utils/tanggal_api.dart';
import 'package:flutter/foundation.dart';

/// Metode pencairan dari API ("tunai" / "transfer").
enum MetodePencairan {
  tunai,
  transfer,
  lainnya;

  static MetodePencairan dariKode(String? kode) =>
      switch (kode?.toLowerCase()) {
        'tunai' => tunai,
        'transfer' => transfer,
        _ => lainnya,
      };
}

/// Satu pencairan saldo (read-only; diinput admin, disetujui owner di web).
@immutable
class Pencairan {
  const Pencairan({
    required this.id,
    required this.tanggal,
    required this.status,
    required this.metode,
    required this.nominal,
  });

  factory Pencairan.fromJson(Map<String, dynamic> json) {
    return Pencairan(
      id: bulatDari(json['id']),
      tanggal: parseTanggalApi(teksOpsionalDari(json['tanggal'])),
      status: StatusApi.fromJson(objekDari(json['status'])),
      metode: MetodePencairan.dariKode(teksOpsionalDari(json['metode'])),
      nominal: bulatDari(json['nominal']),
    );
  }

  final int id;
  final DateTime? tanggal;

  /// 1 Menunggu · 2 Disetujui · 4 Ditolak (BRD 5.2).
  final StatusApi status;
  final MetodePencairan metode;
  final int nominal;

  /// Menunggu dan Disetujui mengurangi saldo; Ditolak tidak (BRD 5.1).
  bool get mengurangiSaldo => status.kode == 1 || status.kode == 2;
}

/// Respons GET /pencairan?page= (PRD 8.4).
@immutable
class RiwayatPencairan {
  const RiwayatPencairan({required this.saldo, required this.halaman});

  factory RiwayatPencairan.fromJson(Map<String, dynamic> json) {
    return RiwayatPencairan(
      saldo: bulatDari(json['saldo']),
      halaman: Halaman.fromJson(json, Pencairan.fromJson),
    );
  }

  final int saldo;
  final Halaman<Pencairan> halaman;
}
