import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

/// Foto yang dipilih nasabah dari galeri.
@immutable
class FotoDipilih {
  const FotoDipilih({required this.namaFile, required this.isi});

  final String namaFile;
  final Uint8List isi;
}

typedef PemilihFoto = Future<FotoDipilih?> Function();

/// Buka galeri; null bila nasabah batal memilih. Foto tidak dikompres agar
/// batas 2 MB diperiksa terhadap berkas asli (PRD 7.2, uji T-15).
Future<FotoDipilih?> pilihFotoDariGaleri() async {
  final berkas = await ImagePicker().pickImage(source: ImageSource.gallery);
  if (berkas == null) return null;
  return FotoDipilih(namaFile: berkas.name, isi: await berkas.readAsBytes());
}
