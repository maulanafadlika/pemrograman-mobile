import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/config/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Kondisi kosong satu seksi jadwal (Figma 11:1033): kartu berbingkai
/// putus-putus dengan ikon kalender dan "Jadwal belum tersedia".
class JadwalKosong extends StatelessWidget {
  const JadwalKosong({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _BingkaiPutus(),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.kosongVertikal,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              size: AppSpacing.iconSize,
              color: AppColors.textPlaceholder,
            ),
            const SizedBox(height: AppSpacing.labelGap),
            Text(
              AppStrings.jadwalBelumTersedia,
              style: AppTextStyles.judulKosong,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// Latar putih + border abu-abu putus-putus bersudut 16.
class _BingkaiPutus extends CustomPainter {
  const _BingkaiPutus();

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(AppSpacing.radiusCard),
    );
    canvas.drawRRect(rrect, Paint()..color = AppColors.surface);
    final garis = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppSpacing.borderWidth;
    for (final metric
        in (Path()..addRRect(rrect.deflate(0.5))).computeMetrics()) {
      for (var d = 0.0;
          d < metric.length;
          d += AppSpacing.garisPutus + AppSpacing.celahPutus) {
        canvas.drawPath(
          metric.extractPath(d, d + AppSpacing.garisPutus),
          garis,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_BingkaiPutus oldDelegate) => false;
}
