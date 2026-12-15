import 'package:bank_sampah_nasabah/config/app_colors.dart';
import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:flutter/material.dart';

/// Kartu putih standar: border abu-abu, sudut 16, bayangan ringan (PRD 5.4).
/// Isi dipotong mengikuti sudut; [onTap] membuat kartu bisa diketuk.
class KartuPutih extends StatelessWidget {
  const KartuPutih({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.onTap,
    this.warnaBorder = AppColors.border,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color warnaBorder;

  static const BorderRadius _sudut =
      BorderRadius.all(Radius.circular(AppSpacing.radiusCard));

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: _sudut,
        boxShadow: AppColors.shadowKartu,
      ),
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: _sudut,
          side: BorderSide(color: warnaBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
