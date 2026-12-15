import 'package:flutter/material.dart';

/// Foto profil bulat. Tanpa [fotoUrl] (atau bila gagal dimuat) tampil foto
/// default web (`dumy.png`).
class FotoProfil extends StatelessWidget {
  const FotoProfil({super.key, required this.ukuran, this.fotoUrl});

  static const String fotoDefault = 'assets/images/dumy.png';

  final double ukuran;
  final String? fotoUrl;

  @override
  Widget build(BuildContext context) {
    final url = fotoUrl;
    final bawaan = Image.asset(
      fotoDefault,
      width: ukuran,
      height: ukuran,
      fit: BoxFit.cover,
    );
    return ClipOval(
      child: url == null
          ? bawaan
          : Image.network(
              url,
              width: ukuran,
              height: ukuran,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => bawaan,
            ),
    );
  }
}
