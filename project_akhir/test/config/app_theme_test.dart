import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AppTheme.light memakai design tokens', (tester) async {
    late ThemeData theme;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Builder(
          builder: (context) {
            theme = Theme.of(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(theme.colorScheme.primary, AppColors.primary);
    expect(theme.colorScheme.error, AppColors.keluar);
    expect(theme.scaffoldBackgroundColor, AppColors.background);
    expect(theme.appBarTheme.backgroundColor, AppColors.surface);
    expect(theme.textTheme.bodyMedium?.fontFamily, contains('Inter'));
    expect(theme.textTheme.bodyMedium?.color, AppColors.text);

    final cardShape = theme.cardTheme.shape as RoundedRectangleBorder?;
    expect(
      cardShape?.borderRadius,
      const BorderRadius.all(Radius.circular(AppSpacing.radiusCard)),
    );
  });
}
