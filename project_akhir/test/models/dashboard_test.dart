import 'package:bank_sampah_nasabah/data/dummy_beranda_repository.dart';
import 'package:bank_sampah_nasabah/models/dashboard.dart';
import 'package:bank_sampah_nasabah/models/jadwal.dart';
import 'package:bank_sampah_nasabah/models/mutasi_saldo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Dashboard.fromJson', () {
    test('membaca contoh respons GET /dashboard (PRD 8.4)', () {
      final data = Dashboard.fromJson(DummyBerandaRepository.contohJson);

      expect(data.nama, 'Budi');
      expect(data.saldo, 543802);
      expect(data.kartu.idMember, 'M.001.1.2021');
      expect(data.kartu.kategori, 'UMUM');
      expect(data.kartu.fotoUrl, isNull);
      expect(data.riwayatTerbaru, hasLength(3));
      expect(data.jadwalAngkut, hasLength(1));

      final pertama = data.riwayatTerbaru.first;
      expect(pertama.jenis, JenisMutasi.penimbangan);
      expect(pertama.masuk, isTrue);
      expect(pertama.jumlah, 25000);
      expect(pertama.saldoBerjalan, 543802);
      expect(pertama.tanggal, DateTime.utc(2026, 11, 2, 9, 15));
      expect(data.riwayatTerbaru[1].masuk, isFalse);

      final jadwal = data.jadwalAngkut.single;
      expect(jadwal.status, StatusJadwal.akanDatang);
      expect(jadwal.tanggal, DateTime.utc(2026, 11, 12));
      expect(jadwal.hari, 'Kamis');
    });

    test('objek kosong tidak crash', () {
      final data = Dashboard.fromJson(const {});

      expect(data.nama, '');
      expect(data.saldo, 0);
      expect(data.kartu.idMember, '');
      expect(data.riwayatTerbaru, isEmpty);
      expect(data.jadwalAngkut, isEmpty);
    });

    test('saldo minus, desimal, dan teks angka', () {
      expect(Dashboard.fromJson(const {'saldo': -5000}).saldo, -5000);
      expect(Dashboard.fromJson(const {'saldo': 1500.6}).saldo, 1501);
      expect(Dashboard.fromJson(const {'saldo': '2500'}).saldo, 2500);
      expect(Dashboard.fromJson(const {'saldo': 'abc'}).saldo, 0);
    });

    test('elemen daftar yang bukan objek dilewati', () {
      final data = Dashboard.fromJson(const {
        'riwayat_terbaru': [
          null,
          'x',
          {'jenis': 'konversi'}
        ],
        'jadwal_angkut': 'bukan daftar',
      });

      expect(data.riwayatTerbaru, hasLength(1));
      expect(data.jadwalAngkut, isEmpty);
    });
  });

  group('MutasiSaldo.fromJson', () {
    test('jenis dikenali per kode API', () {
      const kode = {
        'penimbangan': JenisMutasi.penimbangan,
        'konversi': JenisMutasi.konversi,
        'pencairan': JenisMutasi.pencairan,
        'penyesuaian': JenisMutasi.penyesuaian,
        'jasa_angkut': JenisMutasi.jasaAngkut,
        'bagi_hasil': JenisMutasi.bagiHasil,
      };
      kode.forEach((api, jenis) {
        expect(MutasiSaldo.fromJson({'jenis': api}).jenis, jenis);
      });
    });

    test('kode tak dikenal, arah, dan tanggal tidak valid', () {
      final mutasi = MutasiSaldo.fromJson(const {
        'jenis': 'baru',
        'arah': 'aneh',
        'tanggal': 'kemarin',
        'deskripsi': '  ',
      });

      expect(mutasi.jenis, JenisMutasi.lainnya);
      expect(mutasi.masuk, isFalse);
      expect(mutasi.tanggal, isNull);
      expect(mutasi.deskripsi, isNull);
    });
  });

  test('Jadwal.fromJson: status dikenali dan kode tak dikenal', () {
    expect(Jadwal.fromJson(const {'status': 'hari_ini'}).status,
        StatusJadwal.hariIni);
    expect(Jadwal.fromJson(const {'status': 'selesai'}).status,
        StatusJadwal.selesai);
    expect(Jadwal.fromJson(const {'status': 2}).status, StatusJadwal.lainnya);
  });
}
