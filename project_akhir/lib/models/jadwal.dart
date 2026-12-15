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

/// Jenis jadwal umum (FR-06). Kode = nilai `jenis` dari API.
enum JenisJadwal {
  angkut('angkut'),
  konversi('konversi'),
  lainnya('');

  const JenisJadwal(this.kode);

  final String kode;

  /// Tanpa `jenis` (mis. /dashboard `jadwal_angkut`) dianggap angkut.
  static JenisJadwal dariKode(Object? kode) => kode == null
      ? angkut
      : values.firstWhere(
          (jenis) => jenis.kode.isNotEmpty && jenis.kode == kode,
          orElse: () => lainnya,
        );
}

/// Jadwal pengangkutan sampah atau konversi emas
/// (/jadwal dan /dashboard `jadwal_angkut`).
@immutable
class Jadwal {
  const Jadwal({
    this.jenis = JenisJadwal.angkut,
    required this.tanggal,
    required this.hari,
    required this.status,
    this.catatan,
  });

  factory Jadwal.fromJson(Map<String, dynamic> json) {
    return Jadwal(
      jenis: JenisJadwal.dariKode(json['jenis']),
      tanggal: parseTanggalApi(teksOpsionalDari(json['tanggal'])),
      hari: teksDari(json['hari']),
      status: StatusJadwal.dariKode(json['status']),
      catatan: teksOpsionalDari(json['catatan']),
    );
  }

  final JenisJadwal jenis;
  final DateTime? tanggal;

  /// Nama hari dari API, mis. "Kamis".
  final String hari;
  final StatusJadwal status;
  final String? catatan;
}

/// Respons GET /jadwal: satu daftar, dikelompokkan per jenis di aplikasi.
@immutable
class JadwalUmum {
  const JadwalUmum({required this.angkut, required this.konversi});

  factory JadwalUmum.fromJson(Map<String, dynamic> json) {
    final semua = daftarDari(json['data'], Jadwal.fromJson);
    List<Jadwal> dengan(JenisJadwal jenis) =>
        List.unmodifiable(semua.where((j) => j.jenis == jenis));
    return JadwalUmum(
      angkut: dengan(JenisJadwal.angkut),
      konversi: dengan(JenisJadwal.konversi),
    );
  }

  /// Seksi "Pengangkutan Sampah".
  final List<Jadwal> angkut;

  /// Seksi "Konversi Emas".
  final List<Jadwal> konversi;
}
