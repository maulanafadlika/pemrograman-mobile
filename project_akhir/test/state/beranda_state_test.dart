import 'package:bank_sampah_nasabah/data/dummy_beranda_repository.dart';
import 'package:bank_sampah_nasabah/models/dashboard.dart';
import 'package:bank_sampah_nasabah/state/beranda_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/beranda_repository_palsu.dart';

void main() {
  final contoh = Dashboard.fromJson(DummyBerandaRepository.contohJson);

  test('muat berhasil mengisi data', () async {
    final state = BerandaState(BerandaRepositoryPalsu([contoh]));

    await state.muat();

    expect(state.data, same(contoh));
    expect(state.memuat, isFalse);
    expect(state.galat, isNull);
  });

  test('muat ulang gagal: galat terisi, data lama tetap ada', () async {
    final state = BerandaState(BerandaRepositoryPalsu([contoh, galatJaringan]));

    await state.muat();
    await state.muat();

    expect(state.data, same(contoh));
    expect(state.galat, galatJaringan);
  });

  test('muat tidak berjalan ganda saat masih memuat', () async {
    final repo = BerandaRepositoryPalsu([contoh]);
    final state = BerandaState(repo);

    await Future.wait([state.muat(), state.muat()]);

    expect(repo.dipanggil, 1);
  });

  test('alihkanSaldo membalik pilihan sembunyikan saldo', () {
    final state = BerandaState(BerandaRepositoryPalsu([contoh]));

    expect(state.saldoTersembunyi, isFalse);
    state.alihkanSaldo();
    expect(state.saldoTersembunyi, isTrue);
    state.alihkanSaldo();
    expect(state.saldoTersembunyi, isFalse);
  });
}
