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

/// Satu jadwal pengangkutan sampah atau konversi emas
/// (/jadwal dan /dashboard `jadwal_angkut`). Tanggal tanpa jam.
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

/// Respons GET /jadwal: satu slot per jenis, seperti halaman jadwal web
/// (bukan daftar). Null = jadwal belum tersedia.
@immutable
class JadwalUmum {
  const JadwalUmum({required this.angkut, required this.konversi});

  factory JadwalUmum.fromJson(Map<String, dynamic> json) {
    final data = objekDari(json['data']);
    Jadwal? slot(Object? nilai) =>
        nilai is Map<String, dynamic> ? Jadwal.fromJson(nilai) : null;
    return JadwalUmum(
      angkut: slot(data['angkut']),
      konversi: slot(data['konversi']),
    );
  }

  /// Jadwal angkut aktif terbaru (seksi "Pengangkutan Sampah").
  final Jadwal? angkut;

  /// Jadwal konversi emas terbaru (seksi "Konversi Emas").
  final Jadwal? konversi;
}
