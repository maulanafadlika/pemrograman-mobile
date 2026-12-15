import 'package:bank_sampah_nasabah/state/privasi_saldo_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('alihkan membalik pilihan sembunyikan saldo', () {
    final state = PrivasiSaldoState();

    expect(state.tersembunyi, isFalse);
    state.alihkan();
    expect(state.tersembunyi, isTrue);
    state.alihkan();
    expect(state.tersembunyi, isFalse);
  });
}
