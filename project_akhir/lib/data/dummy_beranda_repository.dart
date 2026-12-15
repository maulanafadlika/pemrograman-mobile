import 'package:bank_sampah_nasabah/data/beranda_repository.dart';
import 'package:bank_sampah_nasabah/models/dashboard.dart';

/// Data contoh Beranda selama API Laravel belum tersedia. Isinya mengikuti
/// bentuk respons PRD 8.4 dan angka mockup Figma, lalu dibaca lewat
/// Dashboard.fromJson agar jalur parsing ikut teruji.
class DummyBerandaRepository implements BerandaRepository {
  DummyBerandaRepository({this.jeda = const Duration(milliseconds: 600)});

  /// Jeda buatan agar indikator loading terlihat seperti memanggil API.
  final Duration jeda;

  static const Map<String, dynamic> contohJson = {
    'nama': 'Budi',
    'saldo': 543802,
    'kartu': {
      'id_member': 'M.001.1.2021',
      'kategori': 'UMUM',
      'foto_url': null,
    },
    'riwayat_terbaru': [
      {
        'tanggal': '2026-11-02T09:15:00+07:00',
        'jenis': 'penimbangan',
        'arah': 'masuk',
        'jumlah': 25000,
        'saldo_berjalan': 543802,
      },
      {
        'tanggal': '2026-10-20T10:12:00+07:00',
        'jenis': 'konversi',
        'arah': 'keluar',
        'jumlah': 251000,
        'saldo_berjalan': 518802,
      },
      {
        'tanggal': '2026-10-07T15:40:00+07:00',
        'jenis': 'pencairan',
        'arah': 'keluar',
        'jumlah': 98140,
        'saldo_berjalan': 769802,
      },
    ],
    'jadwal_angkut': [
      {
        'tanggal': '2026-11-12',
        'hari': 'Kamis',
        'status': 'akan_datang',
        'catatan': 'Siapkan sampah terpilah sebelum pukul 08.00',
      },
    ],
  };

  @override
  Future<Dashboard> ambilDashboard() async {
    await Future<void>.delayed(jeda);
    return Dashboard.fromJson(contohJson);
  }
}
