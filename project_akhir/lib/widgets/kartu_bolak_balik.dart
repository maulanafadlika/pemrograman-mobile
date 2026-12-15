import 'dart:math' as math;

import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:flutter/material.dart';

/// Kartu yang dibalik dengan animasi flip saat diketuk (PRD S-09).
class KartuBolakBalik extends StatefulWidget {
  const KartuBolakBalik({
    super.key,
    required this.depan,
    required this.belakang,
  });

  final Widget depan;
  final Widget belakang;

  @override
  State<KartuBolakBalik> createState() => _KartuBolakBalikState();
}

class _KartuBolakBalikState extends State<KartuBolakBalik>
    with SingleTickerProviderStateMixin {
  static const Duration _durasi = Duration(milliseconds: 500);

  /// Kedalaman perspektif agar putaran terlihat tiga dimensi.
  static const double _perspektif = 0.001;

  late final AnimationController _putar =
      AnimationController(vsync: this, duration: _durasi);

  @override
  void dispose() {
    _putar.dispose();
    super.dispose();
  }

  void _balik() {
    final keBelakang = _putar.status == AnimationStatus.dismissed ||
        _putar.status == AnimationStatus.reverse;
    keBelakang ? _putar.forward() : _putar.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: AppStrings.balikKartu,
      child: GestureDetector(
        onTap: _balik,
        child: AnimatedBuilder(
          animation: _putar,
          builder: (context, _) {
            final sudut = Curves.easeInOut.transform(_putar.value) * math.pi;
            final tampakBelakang = sudut > math.pi / 2;
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, _perspektif)
                ..rotateY(sudut),
              child: tampakBelakang
                  ? Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(math.pi),
                      child: widget.belakang,
                    )
                  : widget.depan,
            );
          },
        ),
      ),
    );
  }
}
