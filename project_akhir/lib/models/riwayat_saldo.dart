import 'package:bank_sampah_nasabah/models/halaman.dart';
import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/models/mutasi_saldo.dart';
import 'package:flutter/foundation.dart';

/// Respons GET /riwayat?page= : saldo aktif + satu halaman mutasi.
@immutable
class RiwayatSaldo {
  const RiwayatSaldo({required this.saldo, required this.halaman});

  factory RiwayatSaldo.fromJson(Map<String, dynamic> json) {
    return RiwayatSaldo(
      saldo: bulatDari(json['saldo']),
      halaman: Halaman.fromJson(json, MutasiSaldo.fromJson),
    );
  }

  /// Saldo dari backend; bisa minus.
  final int saldo;
  final Halaman<MutasiSaldo> halaman;
}
