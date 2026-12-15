import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:flutter/material.dart';

/// Dialog konfirmasi aksi berisiko (Keluar, Hapus Foto): Batal / [aksi]
/// merah. Hasil true bila dikonfirmasi.
class DialogKonfirmasi extends StatelessWidget {
  const DialogKonfirmasi({
    super.key,
    required this.judul,
    required this.pesan,
    required this.aksi,
  });

  final String judul;
  final String pesan;
  final String aksi;

  static Future<bool> tampilkan(
    BuildContext context, {
    required String judul,
    required String pesan,
    required String aksi,
  }) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (_) => DialogKonfirmasi(judul: judul, pesan: pesan, aksi: aksi),
    );
    return yakin ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    return AlertDialog(
      title: Text(judul),
      content: Text(pesan),
      actions: [
        TextButton(
          onPressed: () => navigator.pop(false),
          child: const Text(AppStrings.batal),
        ),
        TextButton(
          style: TextButton.styleFrom(foregroundColor: AppColors.keluar),
          onPressed: () => navigator.pop(true),
          child: Text(aksi),
        ),
      ],
    );
  }
}
