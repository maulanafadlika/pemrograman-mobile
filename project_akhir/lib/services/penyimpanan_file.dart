import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';

typedef PenyimpanPdf = Future<String?> Function(String namaFile, Uint8List isi);

/// PDF yang sudah disimpan (kartu anggota, manual book).
@immutable
class UnduhanPdf {
  const UnduhanPdf({required this.namaFile, required this.isi, this.lokasi});

  final String namaFile;
  final Uint8List isi;

  /// Lokasi berkas di perangkat; null bila diunduh lewat browser.
  final String? lokasi;
}

/// Menyimpan PDF ke folder dokumen aplikasi dan mengembalikan lokasinya.
///
/// Di web (pengembangan dengan Chrome) tidak ada sistem berkas, jadi PDF
/// langsung diunduh lewat browser dan hasilnya null.
Future<String?> simpanPdf(String namaFile, Uint8List isi) async {
  if (kIsWeb) {
    await Printing.sharePdf(bytes: isi, filename: namaFile);
    return null;
  }
  final folder = await getApplicationDocumentsDirectory();
  final berkas = File('${folder.path}${Platform.pathSeparator}$namaFile');
  await berkas.writeAsBytes(isi, flush: true);
  return berkas.path;
}
