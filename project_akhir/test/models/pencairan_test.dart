import 'package:bank_sampah_nasabah/data/dummy_pencairan_repository.dart';
import 'package:bank_sampah_nasabah/models/pencairan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('RiwayatPencairan.fromJson membaca contoh PRD 8.4', () {
    final riwayat =
        RiwayatPencairan.fromJson(DummyPencairanRepository.contohJson);
    final p = riwayat.halaman.data.first;

    expect(riwayat.saldo, 543802);
    expect(riwayat.halaman.data, hasLength(3));
    expect(p.id, 40);
    expect(p.tanggal, DateTime.utc(2026, 10, 7, 15, 40));
    expect(p.status.kode, 2);
    expect(p.status.label, 'Disetujui');
    expect(p.metode, MetodePencairan.tunai);
    expect(p.nominal, 98140);
    expect(riwayat.halaman.data[1].metode, MetodePencairan.transfer);
  });

  test('mengurangiSaldo: Menunggu & Disetujui ya, Ditolak tidak', () {
    Pencairan dengan(int kode) => Pencairan.fromJson({
          'status': {'kode': kode, 'label': '-'},
        });
    expect(dengan(1).mengurangiSaldo, isTrue);
    expect(dengan(2).mengurangiSaldo, isTrue);
    expect(dengan(4).mengurangiSaldo, isFalse);
  });

  test('field hilang / metode tak dikenal tidak crash', () {
    final p = Pencairan.fromJson(const {'metode': 'cek'});
    expect(p.metode, MetodePencairan.lainnya);
    expect(p.tanggal, isNull);
    expect(p.nominal, 0);
    expect(MetodePencairan.dariKode('TRANSFER'), MetodePencairan.transfer);
  });
}
