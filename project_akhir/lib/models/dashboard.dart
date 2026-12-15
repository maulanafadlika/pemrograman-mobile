import 'package:bank_sampah_nasabah/models/jadwal.dart';
import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/models/mutasi_saldo.dart';
import 'package:flutter/foundation.dart';

/// Ringkasan kartu nasabah di Beranda (/dashboard `kartu`).
@immutable
class KartuNasabah {
  const KartuNasabah({
    required this.idMember,
    required this.kategori,
    this.fotoUrl,
  });

  factory KartuNasabah.fromJson(Map<String, dynamic> json) {
    return KartuNasabah(
      idMember: teksDari(json['id_member']),
      kategori: teksDari(json['kategori']),
      fotoUrl: teksOpsionalDari(json['foto_url']),
    );
  }

  final String idMember;

  /// Kategori nasabah, mis. "UMUM" atau "PT".
  final String kategori;
  final String? fotoUrl;
}

/// Data Beranda (GET /dashboard, PRD 8.4).
@immutable
class Dashboard {
  const Dashboard({
    required this.nama,
    required this.saldo,
    required this.kartu,
    required this.riwayatTerbaru,
    required this.jadwalAngkut,
  });

  factory Dashboard.fromJson(Map<String, dynamic> json) {
    return Dashboard(
      nama: teksDari(json['nama']),
      saldo: bulatDari(json['saldo']),
      kartu: KartuNasabah.fromJson(objekDari(json['kartu'])),
      riwayatTerbaru: daftarDari(json['riwayat_terbaru'], MutasiSaldo.fromJson),
      jadwalAngkut: daftarDari(json['jadwal_angkut'], Jadwal.fromJson),
    );
  }

  final String nama;

  /// Saldo dari backend; bisa minus (BR-02).
  final int saldo;
  final KartuNasabah kartu;
  final List<MutasiSaldo> riwayatTerbaru;
  final List<Jadwal> jadwalAngkut;
}
