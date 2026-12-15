import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/daftar_berhalaman_state.dart';
import 'package:bank_sampah_nasabah/widgets/keadaan_data.dart';
import 'package:bank_sampah_nasabah/widgets/muat_berikutnya.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Daftar berhalaman standar (PRD 6): memuat / galat + Coba lagi / kosong,
/// pull-to-refresh, dan halaman berikutnya saat menggulir mendekati bawah.
/// Membaca [DaftarBerhalamanState] dari context.
class DaftarBerhalaman<R, T> extends StatefulWidget {
  const DaftarBerhalaman({
    super.key,
    required this.kepala,
    required this.item,
    required this.pesanKosong,
    this.atas = const [],
    this.jarak = AppSpacing.md,
  });

  /// Selalu tampil paling atas (mis. judul halaman).
  final List<Widget> atas;

  /// Tampil setelah data ada, di atas daftar (mis. kartu saldo).
  final List<Widget> Function(R respons) kepala;
  final Widget Function(T item) item;
  final String pesanKosong;

  /// Jarak antarbaris.
  final double jarak;

  @override
  State<DaftarBerhalaman<R, T>> createState() => _DaftarBerhalamanState<R, T>();
}

class _DaftarBerhalamanState<R, T> extends State<DaftarBerhalaman<R, T>> {
  /// Halaman berikutnya dimuat saat sisa gulir kurang dari jarak ini.
  static const double _ambangMuat = 300;

  final ScrollController _gulir = ScrollController();

  DaftarBerhalamanState<R, T> get _state =>
      context.read<DaftarBerhalamanState<R, T>>();

  @override
  void initState() {
    super.initState();
    _gulir.addListener(_cekUjung);
  }

  @override
  void dispose() {
    _gulir.dispose();
    super.dispose();
  }

  void _cekUjung() {
    if (_gulir.position.extentAfter < _ambangMuat &&
        _state.galatBerikutnya == null) {
      _state.muatBerikutnya();
    }
  }

  /// Bila muat ulang gagal saat daftar lama masih ada, daftar lama tetap
  /// tampil dan galat diberitahukan lewat SnackBar.
  Future<void> _muatUlang() async {
    final state = _state;
    await state.muat();
    final galat = state.galat;
    if (!mounted || galat == null || state.daftar == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(galat.pesan)));
  }

  @override
  Widget build(BuildContext context) {
    final daftar =
        context.select<DaftarBerhalamanState<R, T>, List<T>?>((s) => s.daftar);
    final respons =
        context.select<DaftarBerhalamanState<R, T>, R?>((s) => s.respons);
    final galat = context
        .select<DaftarBerhalamanState<R, T>, AppException?>((s) => s.galat);
    // Halaman pertama mungkin belum memenuhi layar: cek ujung setelah tampil.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _gulir.hasClients) _cekUjung();
    });
    final isi = <Widget>[
      ...widget.atas,
      if (daftar == null || respons == null)
        galat == null
            ? const KeadaanMuat.memuat()
            : KeadaanMuat.galat(pesan: galat.pesan, onCobaLagi: _state.muat)
      else ...[
        ...widget.kepala(respons),
        if (daftar.isEmpty) PesanKosong(pesan: widget.pesanKosong),
        for (final item in daftar) widget.item(item),
        _Footer<R, T>(),
      ],
    ];
    return RefreshIndicator(
      onRefresh: _muatUlang,
      child: ListView.separated(
        controller: _gulir,
        physics: const AlwaysScrollableScrollPhysics(),
        // Ruang bawah agar item terakhir tidak tertutup tombol WhatsApp.
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg * 2 + AppSpacing.whatsappButtonSize,
        ),
        itemCount: isi.length,
        itemBuilder: (_, i) => isi[i],
        separatorBuilder: (_, __) => SizedBox(height: widget.jarak),
      ),
    );
  }
}

/// Bawah daftar: memuat halaman berikutnya, atau galatnya + Coba lagi.
class _Footer<R, T> extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final (memuat, galat) =
        context.select<DaftarBerhalamanState<R, T>, (bool, AppException?)>(
      (s) => (s.memuatBerikutnya, s.galatBerikutnya),
    );
    if (memuat) return const MuatBerikutnya.memuat();
    if (galat != null) {
      return MuatBerikutnya.galat(
        pesan: galat.pesan,
        onCobaLagi: context.read<DaftarBerhalamanState<R, T>>().muatBerikutnya,
      );
    }
    return const SizedBox.shrink();
  }
}
