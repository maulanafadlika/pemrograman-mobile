import 'package:bank_sampah_nasabah/state/riwayat_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/beranda_repository_palsu.dart' show galatJaringan;
import '../support/riwayat_repository_palsu.dart';

void main() {
  final satu = halamanContoh(halaman: 1, halamanTerakhir: 2);
  final dua = halamanContoh(halaman: 2, halamanTerakhir: 2, jumlah: 9);

  test('muat mengisi halaman pertama', () async {
    final state = buatRiwayatState(RiwayatRepositoryPalsu([satu]));

    await state.muat();

    expect(state.daftar, hasLength(15));
    expect(state.respons?.saldo, 543802);
    expect(state.total, 24);
    expect(state.adaBerikutnya, isTrue);
  });

  test('muatBerikutnya menambah halaman 2 lalu berhenti', () async {
    final repo = RiwayatRepositoryPalsu([satu, dua]);
    final state = buatRiwayatState(repo);

    await state.muat();
    await state.muatBerikutnya();
    await state.muatBerikutnya(); // sudah halaman terakhir

    expect(state.daftar, hasLength(24));
    expect(state.adaBerikutnya, isFalse);
    expect(repo.halamanDiminta, [1, 2]);
  });

  test('galat halaman berikutnya: daftar tetap, bisa dicoba lagi', () async {
    final repo = RiwayatRepositoryPalsu([satu, galatJaringan, dua]);
    final state = buatRiwayatState(repo);

    await state.muat();
    await state.muatBerikutnya();
    expect(state.daftar, hasLength(15));
    expect(state.galatBerikutnya, galatJaringan);

    await state.muatBerikutnya();
    expect(state.daftar, hasLength(24));
    expect(state.galatBerikutnya, isNull);
    expect(repo.halamanDiminta, [1, 2, 2]);
  });

  test('muat ulang kembali ke halaman 1', () async {
    final repo = RiwayatRepositoryPalsu([satu, dua, satu]);
    final state = buatRiwayatState(repo);

    await state.muat();
    await state.muatBerikutnya();
    await state.muat();

    expect(state.daftar, hasLength(15));
    expect(state.adaBerikutnya, isTrue);
    expect(repo.halamanDiminta, [1, 2, 1]);
  });

  test('halaman berikutnya tidak dimuat ganda', () async {
    final repo = RiwayatRepositoryPalsu([satu, dua]);
    final state = buatRiwayatState(repo);

    await state.muat();
    await Future.wait([state.muatBerikutnya(), state.muatBerikutnya()]);

    expect(repo.halamanDiminta, [1, 2]);
  });

  test('galat halaman pertama: daftar null dan galat terisi', () async {
    final state = buatRiwayatState(RiwayatRepositoryPalsu([galatJaringan]));

    await state.muat();

    expect(state.daftar, isNull);
    expect(state.galat, galatJaringan);
  });
}
