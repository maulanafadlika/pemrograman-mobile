import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/ganti_password_state.dart';
import 'package:bank_sampah_nasabah/widgets/back_app_bar.dart';
import 'package:bank_sampah_nasabah/widgets/field_password.dart';
import 'package:bank_sampah_nasabah/widgets/kotak_info.dart';
import 'package:bank_sampah_nasabah/widgets/loading_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Ganti Password (S-11, Figma 11:1123): password lama, password baru,
/// konfirmasi. Sukses → SnackBar lalu kembali ke Profil.
class GantiPasswordPage extends StatelessWidget {
  const GantiPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: const BackAppBar(judul: AppStrings.gantiPassword),
      body: ChangeNotifierProvider(
        create: (context) =>
            GantiPasswordState(context.read<ProfilRepository>()),
        child: const _FormGantiPassword(),
      ),
    );
  }
}

class _FormGantiPassword extends StatefulWidget {
  const _FormGantiPassword();

  @override
  State<_FormGantiPassword> createState() => _FormGantiPasswordState();
}

class _FormGantiPasswordState extends State<_FormGantiPassword> {
  final _formKey = GlobalKey<FormState>();
  final _lama = TextEditingController();
  final _baru = TextEditingController();
  final _konfirmasi = TextEditingController();

  @override
  void dispose() {
    _lama.dispose();
    _baru.dispose();
    _konfirmasi.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final berhasil = await context.read<GantiPasswordState>().simpan(
          passwordLama: _lama.text,
          passwordBaru: _baru.text,
          konfirmasi: _konfirmasi.text,
        );
    if (!berhasil) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text(AppStrings.passwordDiubah)),
      );
    navigator.pop();
  }

  void _hapusGalat(String _) => context.read<GantiPasswordState>().hapusGalat();

  @override
  Widget build(BuildContext context) {
    final galat =
        context.select<GantiPasswordState, AppException?>((s) => s.galat);
    final menyimpan =
        context.select<GantiPasswordState, bool>((s) => s.menyimpan);
    final galatField = galat?.galatField ?? const <String, String>{};
    // Galat tanpa rincian field (mis. jaringan) tampil di atas tombol.
    final galatUmum = galat != null && galatField.isEmpty ? galat.pesan : null;
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          const KotakInfo.info(pesan: AppStrings.infoGantiPassword),
          const SizedBox(height: AppSpacing.lg),
          FieldPassword(
            label: AppStrings.labelPasswordLama,
            placeholder: AppStrings.placeholderPasswordLama,
            controller: _lama,
            errorText: galatField['password_lama'],
            validator: GantiPasswordState.wajibDiisi,
            onChanged: _hapusGalat,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: AppSpacing.lg),
          FieldPassword(
            label: AppStrings.labelPasswordBaru,
            placeholder: AppStrings.placeholderPasswordBaru,
            controller: _baru,
            errorText: galatField['password'],
            validator: GantiPasswordState.validasiPasswordBaru,
            onChanged: _hapusGalat,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: AppSpacing.lg),
          FieldPassword(
            label: AppStrings.labelKonfirmasiPassword,
            placeholder: AppStrings.placeholderKonfirmasiPassword,
            controller: _konfirmasi,
            errorText: galatField['password_confirmation'],
            validator: (nilai) =>
                GantiPasswordState.validasiKonfirmasi(nilai, _baru.text),
            onChanged: _hapusGalat,
            onSubmitted: (_) => _simpan(),
            textInputAction: TextInputAction.done,
          ),
          if (galatUmum != null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(galatUmum, style: AppTextStyles.galat),
          ],
          const SizedBox(height: AppSpacing.lg),
          LoadingButton(
            label: AppStrings.simpan,
            loading: menyimpan,
            onPressed: _simpan,
          ),
        ],
      ),
    );
  }
}
