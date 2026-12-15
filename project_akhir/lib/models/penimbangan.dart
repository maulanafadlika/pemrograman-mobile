import 'package:bank_sampah_nasabah/models/json_parse.dart';
import 'package:bank_sampah_nasabah/models/status_api.dart';
import 'package:bank_sampah_nasabah/utils/tanggal_api.dart';
import 'package:flutter/foundation.dart';

/// Satu baris rincian penimbangan: kategori sampah, berat, harga, subtotal.
@immutable
class ItemPenimbangan {
  const ItemPenimbangan({
    required this.kategori,
    required this.jumlah,
    required this.satuan,
    required this.harga,
    required this.subtotal,
  });

  factory ItemPenimbangan.fromJson(Map<String, dynamic> json) {
    return ItemPenimbangan(
      kategori: teksDari(json['kategori']),
      jumlah: desimalDari(json['jumlah']),
      satuan: teksOpsionalDari(json['satuan']) ?? 'kg',
      harga: bulatDari(json['harga']),
      subtotal: bulatDari(json['subtotal']),
    );
  }

  final String kategori;

  /// Berat atau jumlah, mis. 2.5 (kg).
  final double jumlah;
  final String satuan;

  /// Harga per satuan.
  final int harga;
  final int subtotal;
}

/// Satu transaksi penimbangan (gabungan penimbangan, bagi hasil pengurus,
/// dan penyesuaian) dari GET /transaksi?page= (PRD 8.4). Nilai dari backend;
/// aplikasi tidak menghitung.
@immutable
class Penimbangan {
  const Penimbangan({
    required this.id,
    required this.sumber,
    required this.tanggal,
    required this.status,
    required this.totalDiterima,
    required this.items,
    required this.totalSampah,
    required this.jasaAngkut,
    required this.residuKebijakan,
  });

  factory Penimbangan.fromJson(Map<String, dynamic> json) {
    final jasaAngkut = json['jasa_angkut'];
    return Penimbangan(
      id: bulatDari(json['id']),
      sumber: teksDari(json['sumber']),
      tanggal: parseTanggalApi(teksOpsionalDari(json['tanggal'])),
      status: StatusApi.fromJson(objekDari(json['status'])),
      totalDiterima: bulatDari(json['total_diterima']),
      items: daftarDari(json['items'], ItemPenimbangan.fromJson),
      totalSampah: bulatDari(json['total_sampah']),
      jasaAngkut: jasaAngkut == null ? null : bulatDari(jasaAngkut),
      residuKebijakan: bulatDari(json['residu_kebijakan']),
    );
  }

  final int id;

  /// Asal data di web, mis. "transaction".
  final String sumber;
  final DateTime? tanggal;

  /// 0 Proses · 1 Menunggu · 2 Selesai · 4 Bagi Hasil Pengurus (BRD 5.2).
  final StatusApi status;
  final int totalDiterima;
  final List<ItemPenimbangan> items;
  final int totalSampah;

  /// Null = baris Jasa Angkut tidak ditampilkan (nasabah kategori PT, BR-05).
  final int? jasaAngkut;
  final int residuKebijakan;
}
