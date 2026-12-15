import 'package:flutter/material.dart';

/// Foto profil bulat. Sementara selalu foto default web (`dumy.png`);
/// foto nasabah dari API ditambahkan bersama layar Profil.
class FotoProfil extends StatelessWidget {
  const FotoProfil({super.key, required this.ukuran});

  static const String fotoDefault = 'assets/images/dumy.png';

  final double ukuran;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Image.asset(
        fotoDefault,
        width: ukuran,
        height: ukuran,
        fit: BoxFit.cover,
      ),
    );
  }
}
