import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:bank_sampah_nasabah/widgets/badge_pill.dart';
import 'package:bank_sampah_nasabah/widgets/foto_profil.dart';
import 'package:bank_sampah_nasabah/widgets/kartu_putih.dart';
import 'package:flutter/material.dart';

/// Kartu Informasi Akun (Figma 11:1046): foto, nama, ID member, kategori,
/// lalu email, no. telepon, dan alamat.
class KartuInfoAkun extends StatelessWidget {
  const KartuInfoAkun({super.key, required this.profil});

  final Profil profil;

  @override
  Widget build(BuildContext context) {
    return KartuPutih(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              FotoProfil(
                ukuran: AppSpacing.fotoProfilBesar,
                fotoUrl: profil.fotoUrl,
              ),
              const SizedBox(width: AppSpacing.infoAkunGap),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(profil.nama, style: AppTextStyles.namaProfil),
                    const SizedBox(height: AppSpacing.xs),
                    Text(profil.idMember, style: AppTextStyles.idMemberProfil),
                    if (profil.kategori.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      BadgePill(
                        label: profil.kategori,
                        warna: BadgeColors.gray,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const Divider(
            height: AppSpacing.infoAkunGap * 2,
            thickness: AppSpacing.garisTipis,
            color: AppColors.border,
          ),
          _Isian(label: AppStrings.labelEmail, nilai: profil.email),
          const SizedBox(height: AppSpacing.infoAkunGap),
          _Isian(label: AppStrings.labelNoTelepon, nilai: profil.noTelepon),
          const SizedBox(height: AppSpacing.infoAkunGap),
          _Isian(label: AppStrings.labelAlamat, nilai: profil.alamat),
        ],
      ),
    );
  }
}

/// Label kecil abu-abu + nilai tebal; nilai kosong tampil "-".
class _Isian extends StatelessWidget {
  const _Isian({required this.label, required this.nilai});

  final String label;
  final String nilai;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.teksMiniTebal),
        const SizedBox(height: AppSpacing.sapaanGap),
        Text(
          nilai.isEmpty ? AppStrings.tanpaTanggal : nilai,
          style: AppTextStyles.isiTebal,
        ),
      ],
    );
  }
}
