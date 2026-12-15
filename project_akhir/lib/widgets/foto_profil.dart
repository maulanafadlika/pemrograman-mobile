import 'package:bank_sampah_nasabah/state/foto_profil_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Foto profil bulat (app bar, Profil).
class FotoProfil extends StatelessWidget {
  const FotoProfil({super.key, required this.ukuran, this.fotoUrl});

  static const String fotoDefault = 'assets/images/dumy.png';

  final double ukuran;
  final String? fotoUrl;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox.square(
        dimension: ukuran,
        child: GambarFoto(fotoUrl: fotoUrl),
      ),
    );
  }
}

/// Isi foto nasabah memenuhi ruangnya. Urutan: foto yang diganti/dihapus di
/// sesi ini (FotoProfilState), lalu [fotoUrl] dari API, lalu foto default
/// web (`dumy.png`) bila kosong atau gagal dimuat.
class GambarFoto extends StatelessWidget {
  const GambarFoto({super.key, this.fotoUrl});

  final String? fotoUrl;

  @override
  Widget build(BuildContext context) {
    // Opsional: widget tetap bisa dipakai tanpa FotoProfilState (test).
    final sesi = context.watch<FotoProfilState?>();
    final bawaan = Image.asset(FotoProfil.fotoDefault, fit: BoxFit.cover);
    if (sesi != null && sesi.diganti) {
      final isi = sesi.isi;
      return isi == null ? bawaan : Image.memory(isi, fit: BoxFit.cover);
    }
    final url = fotoUrl;
    if (url == null) return bawaan;
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => bawaan,
    );
  }
}
