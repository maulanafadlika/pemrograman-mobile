import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/widgets/foto_profil.dart';
import 'package:flutter/material.dart';

/// Bingkai kartu anggota: rasio kartu, sudut 12, border abu-abu.
class _BingkaiKartu extends StatelessWidget {
  const _BingkaiKartu({required this.child});

  final Widget child;

  static const BorderRadius _sudut =
      BorderRadius.all(Radius.circular(AppSpacing.radiusInput));

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: _sudut,
        border: Border.all(color: AppColors.border),
      ),
      child: ClipRRect(
        borderRadius: _sudut,
        child: AspectRatio(
          aspectRatio:
              AppSpacing.kartuAnggotaLebar / AppSpacing.kartuAnggotaTinggi,
          child: child,
        ),
      ),
    );
  }
}

/// Kartu anggota sisi depan: template web (member_card_template.png) dengan
/// foto, nama, ID member, dan kategori (Figma 17:1066, 10:841).
///
/// Disusun pada ukuran desain 294 × 187 lalu diskalakan mengikuti lebar,
/// sehingga posisi isian tetap pas di atas gambar template.
class KartuAnggotaDepan extends StatelessWidget {
  const KartuAnggotaDepan({
    super.key,
    required this.nama,
    required this.idMember,
    required this.kategori,
    this.fotoUrl,
  });

  static const String template = 'assets/images/member_card_template.png';

  final String nama;
  final String idMember;
  final String kategori;
  final String? fotoUrl;

  static const double _lebarTeks = AppSpacing.kartuAnggotaLebar -
      AppSpacing.kartuAnggotaTeksKiri -
      AppSpacing.kartuAnggotaFotoKiri;

  @override
  Widget build(BuildContext context) {
    return _BingkaiKartu(
      child: FittedBox(
        child: SizedBox(
          width: AppSpacing.kartuAnggotaLebar,
          height: AppSpacing.kartuAnggotaTinggi,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(template, fit: BoxFit.cover),
              ),
              Positioned(
                left: AppSpacing.kartuAnggotaFotoKiri,
                top: AppSpacing.kartuAnggotaFotoAtas,
                width: AppSpacing.kartuAnggotaFotoLebar,
                height: AppSpacing.kartuAnggotaFotoTinggi,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    AppSpacing.kartuAnggotaFotoRadius,
                  ),
                  child: _Foto(url: fotoUrl),
                ),
              ),
              _teks(nama, AppSpacing.kartuAnggotaNamaAtas,
                  AppTextStyles.kartuNama),
              _teks(idMember, AppSpacing.kartuAnggotaIdAtas,
                  AppTextStyles.kartuIdMember),
              _teks(kategori, AppSpacing.kartuAnggotaKategoriAtas,
                  AppTextStyles.kartuKategori),
            ],
          ),
        ),
      ),
    );
  }

  Widget _teks(String isi, double atas, TextStyle gaya) {
    return Positioned(
      left: AppSpacing.kartuAnggotaTeksKiri,
      top: atas,
      width: _lebarTeks,
      child:
          Text(isi, style: gaya, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
  }
}

/// Kartu anggota sisi belakang: desain web "Belakang Kartu design 2.svg"
/// yang sudah dirender ke PNG berukuran sama dengan template depan.
class KartuAnggotaBelakang extends StatelessWidget {
  const KartuAnggotaBelakang({super.key});

  static const String gambar = 'assets/images/kartu_belakang.png';

  @override
  Widget build(BuildContext context) {
    return _BingkaiKartu(
      child: ColoredBox(
        color: AppColors.kartuBelakangBg,
        child: Image.asset(gambar, fit: BoxFit.cover),
      ),
    );
  }
}

/// Foto nasabah dari API; foto default web bila kosong atau gagal dimuat.
class _Foto extends StatelessWidget {
  const _Foto({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final bawaan = Image.asset(FotoProfil.fotoDefault, fit: BoxFit.cover);
    final alamat = url;
    if (alamat == null) return bawaan;
    return Image.network(
      alamat,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => bawaan,
    );
  }
}
