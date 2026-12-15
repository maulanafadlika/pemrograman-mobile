import 'package:url_launcher/url_launcher.dart';

/// Membuka chat WhatsApp ke [nomor] (format internasional tanpa "+").
/// Mengembalikan false bila tidak ada aplikasi yang bisa membukanya.
Future<bool> bukaWhatsApp(String nomor) async {
  try {
    return await launchUrl(
      Uri.https('wa.me', '/$nomor'),
      mode: LaunchMode.externalApplication,
    );
  } on Exception {
    return false;
  }
}
