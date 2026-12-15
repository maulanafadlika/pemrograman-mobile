import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/utils/tanggal_api.dart';
import 'package:flutter/foundation.dart';

/// Jenis mutasi saldo (badge riwayat). Kode = nilai `jenis` dari API.
enum JenisMutasi {
  penimbangan('penimbangan'),
  konversi('konversi'),
  pencairan('pencairan'),
  penyesuaian('penyesuaian'),
  jasaAngkut('jasa_angkut'),
  bagiHasil('bagi_hasil'),

  /// Kode yang belum dikenal aplikasi.
  lainnya('');

  const JenisMutasi(this.kode);

  final String kode;

  static JenisMutasi dariKode(Object? kode) => values.firstWhere(
        (jenis) => jenis.kode.isNotEmpty && jenis.kode == kode,
        orElse: () => lainnya,
      );
}

/// Satu baris riwayat saldo (/riwayat, /dashboard). Saldo berjalan selalu
/// dari backend; aplikasi tidak menghitung (BR-01).
@immutable
class MutasiSaldo {
  const MutasiSaldo({
    required this.tanggal,
    required this.jenis,
    required this.masuk,
    required this.jumlah,
    required this.saldoBerjalan,
    this.deskripsi,
  });

  factory MutasiSaldo.fromJson(Map<String, dynamic> json) {
    return MutasiSaldo(
      tanggal: parseTanggalApi(teksOpsionalDari(json['tanggal'])),
      jenis: JenisMutasi.dariKode(json['jenis']),
      masuk: json['arah'] == 'masuk',
      jumlah: bulatDari(json['jumlah']),
      saldoBerjalan: bulatDari(json['saldo_berjalan']),
      deskripsi: teksOpsionalDari(json['deskripsi']),
    );
  }

  /// Jam dinding WIB; null bila API tidak mengirim tanggal yang valid.
  final DateTime? tanggal;
  final JenisMutasi jenis;

  /// True = saldo bertambah (`arah: masuk`), false = berkurang.
  final bool masuk;

  /// Nominal positif; tanda diambil dari [masuk].
  final int jumlah;
  final int saldoBerjalan;
  final String? deskripsi;
}
