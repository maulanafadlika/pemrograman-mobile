import 'package:flutter_test/flutter_test.dart';

import 'package:bank_sampah_nasabah/main.dart';

void main() {
  testWidgets('Aplikasi menampilkan halaman awal', (WidgetTester tester) async {
    await tester.pumpWidget(const BankSampahApp());

    expect(find.text('Bank Sampah Nasabah'), findsOneWidget);
  });
}
