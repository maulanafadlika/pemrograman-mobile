import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Aplikasi menampilkan halaman awal', (WidgetTester tester) async {
    await tester.pumpWidget(const BankSampahApp());
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.appName), findsOneWidget);
  });
}
