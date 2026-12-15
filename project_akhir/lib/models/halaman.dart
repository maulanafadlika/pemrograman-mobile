import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:flutter/foundation.dart';

/// Satu halaman daftar dari API (`paginate(15)` Laravel: `data` + `meta`).
@immutable
class Halaman<T> {
  const Halaman({
    required this.data,
    required this.halaman,
    required this.halamanTerakhir,
    required this.total,
  });

  factory Halaman.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic> json) buat,
  ) {
    final meta = objekDari(json['meta']);
    final halaman = bulatDari(meta['current_page']);
    return Halaman(
      data: daftarDari(json['data'], buat),
      halaman: halaman < 1 ? 1 : halaman,
      halamanTerakhir: bulatDari(meta['last_page']),
      total: bulatDari(meta['total']),
    );
  }

  final List<T> data;

  /// Nomor halaman ini, mulai 1.
  final int halaman;
  final int halamanTerakhir;

  /// Jumlah seluruh data di semua halaman.
  final int total;

  bool get adaBerikutnya => halaman < halamanTerakhir;
}
