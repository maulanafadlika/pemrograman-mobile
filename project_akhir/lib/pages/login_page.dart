import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_routes.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/auth_state.dart';
import 'package:bank_sampah_nasabah/widgets/labeled_text_field.dart';
import 'package:bank_sampah_nasabah/widgets/loading_button.dart';
import 'package:bank_sampah_nasabah/widgets/logo_bank_sampah.dart';
import 'package:bank_sampah_nasabah/widgets/tombol_whatsapp.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// S-02 Login (Figma 10:545): email atau ID member + password.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _identitas = TextEditingController();
  final _password = TextEditingController();
  bool _sembunyikanPassword = true;

  @override
  void dispose() {
    _identitas.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _masuk() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final berhasil = await context.read<AuthState>().login(
          login: _identitas.text,
          password: _password.text,
        );
    if (!mounted || !berhasil) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  void _hapusGalat(String _) => context.read<AuthState>().hapusGalat();

  static String? _wajibDiisi(String? nilai) =>
      (nilai == null || nilai.trim().isEmpty) ? AppStrings.wajibDiisi : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.xxxl,
          ),
          child: Form(
            key: _formKey,
            child: AutofillGroup(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: LogoBankSampah(),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const _Judul(),
                  const SizedBox(height: AppSpacing.lg),
                  Selector<AuthState, AppException?>(
                    selector: (_, auth) => auth.galat,
                    builder: (_, galat, __) => _isian(galat),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Selector<AuthState, bool>(
                    selector: (_, auth) => auth.sedangMasuk,
                    builder: (_, sedangMasuk, __) => LoadingButton(
                      label: AppStrings.loginTombol,
                      loading: sedangMasuk,
                      onPressed: _masuk,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const _LupaPassword(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Field login & password. Galat 422 tampil di field terkait; galat lain
  /// (akun bukan nasabah, terlalu banyak percobaan) tampil di bawahnya.
  Widget _isian(AppException? galat) {
    final galatUmum =
        galat != null && galat.galatField.isEmpty ? galat.pesan : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LabeledTextField(
          label: AppStrings.loginLabelIdentitas,
          placeholder: AppStrings.loginPlaceholderIdentitas,
          controller: _identitas,
          errorText: galat?.galatField['login'],
          validator: _wajibDiisi,
          onChanged: _hapusGalat,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.username],
        ),
        const SizedBox(height: AppSpacing.lg),
        LabeledTextField(
          label: AppStrings.loginLabelPassword,
          placeholder: AppStrings.loginPlaceholderPassword,
          controller: _password,
          errorText: galat?.galatField['password'],
          validator: _wajibDiisi,
          onChanged: _hapusGalat,
          onSubmitted: (_) => _masuk(),
          obscureText: _sembunyikanPassword,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.password],
          suffixIcon: IconButton(
            iconSize: AppSpacing.iconSize,
            tooltip: _sembunyikanPassword
                ? AppStrings.tampilkanPassword
                : AppStrings.sembunyikanPassword,
            icon: Icon(
              _sembunyikanPassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
            ),
            onPressed: () => setState(
              () => _sembunyikanPassword = !_sembunyikanPassword,
            ),
          ),
        ),
        if (galatUmum != null) ...[
          const SizedBox(height: AppSpacing.md),
          Text(galatUmum, style: AppTextStyles.galat),
        ],
      ],
    );
  }
}

class _Judul extends StatelessWidget {
  const _Judul();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.loginJudul, style: AppTextStyles.judulHalaman),
        const SizedBox(height: AppSpacing.labelGap),
        Text(AppStrings.loginKeterangan, style: AppTextStyles.keterangan),
      ],
    );
  }
}

/// "Lupa password? Hubungi admin bank sampah" — tautan membuka WhatsApp
/// admin (tidak ada fitur lupa password di aplikasi).
class _LupaPassword extends StatelessWidget {
  const _LupaPassword();

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: AppTextStyles.teksKecil,
        children: [
          const TextSpan(text: '${AppStrings.loginLupaPassword} '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: Semantics(
              link: true,
              child: GestureDetector(
                onTap: () => TombolWhatsApp.hubungiAdmin(context),
                behavior: HitTestBehavior.opaque,
                child: Text(
                  AppStrings.loginHubungiAdmin,
                  style: AppTextStyles.teksKecilTonjol,
                ),
              ),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
