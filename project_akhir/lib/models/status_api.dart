import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:flutter/foundation.dart';

/// Status dari API: kode untuk logika/warna, label untuk tampilan
/// (PRD 8.1: "status dikirim sebagai kode dan label").
@immutable
class StatusApi {
  const StatusApi({required this.kode, required this.label});

  factory StatusApi.fromJson(Map<String, dynamic> json) {
    return StatusApi(
      kode: bulatDari(json['kode']),
      label: teksDari(json['label']),
    );
  }

  final int kode;
  final String label;
}
