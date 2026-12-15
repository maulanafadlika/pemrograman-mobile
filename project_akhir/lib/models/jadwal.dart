import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/utils/tanggal_api.dart';
import 'package:flutter/foundation.dart';

/// Status jadwal (BRD 5.2). Kode = nilai `status` dari API.
enum StatusJadwal {
  hariIni('hari_ini'),
  akanDatang('akan_datang'),
  selesai('selesai'),

  /// Kode yang belum dikenal aplikasi.
  lainnya('');

  const StatusJadwal(this.kode);

  final String kode;

  static StatusJadwal dariKode(Object? kode) => values.firstWhere(
        (status) => status.kode.isNotEmpty && status.kode == kode,
        orElse: () => lainnya,
      );
}

/// Jadwal pengangkutan sampah (/dashboard `jadwal_angkut`).
@immutable
class Jadwal {
  const Jadwal({
    required this.tanggal,
    required this.hari,
    required this.status,
    this.catatan,
  });

  factory Jadwal.fromJson(Map<String, dynamic> json) {
    return Jadwal(
      tanggal: parseTanggalApi(teksOpsionalDari(json['tanggal'])),
      hari: teksDari(json['hari']),
      status: StatusJadwal.dariKode(json['status']),
      catatan: teksOpsionalDari(json['catatan']),
    );
  }

  final DateTime? tanggal;

  /// Nama hari dari API, mis. "Kamis".
  final String hari;
  final StatusJadwal status;
  final String? catatan;
}
