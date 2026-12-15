import 'dart:async';

import 'package:bank_sampah_nasabah/utils/format.dart';
import 'package:intl/date_symbol_data_local.dart';

/// Dijalankan Flutter sebelum setiap file test: memuat data tanggal id_ID
/// seperti `main()` aplikasi.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  await initializeDateFormatting(localeId);
  await testMain();
}
