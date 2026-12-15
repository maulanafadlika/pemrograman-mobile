import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/dummy_auth_repository.dart';
import 'package:bank_sampah_nasabah/data/dummy_profil_repository.dart';
import 'package:bank_sampah_nasabah/state/ganti_password_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('validasi (PRD 7.2)', () {
    test('password lama wajib diisi', () {
      expect(GantiPasswordState.wajibDiisi(''), AppStrings.wajibDiisi);
      expect(GantiPasswordState.wajibDiisi('x'), isNull);
    });

    test('password baru minimal 5 karakter', () {
      expect(
        GantiPasswordState.validasiPasswordBaru(''),
        AppStrings.wajibDiisi,
      );
      expect(
        GantiPasswordState.validasiPasswordBaru('1234'),
        AppStrings.galatMinimalPassword,
      );
      expect(GantiPasswordState.validasiPasswordBaru('12345'), isNull);
    });

    test('konfirmasi harus sama dengan password baru', () {
      expect(
        GantiPasswordState.validasiKonfirmasi('', 'abcde'),
        AppStrings.wajibDiisi,
      );
      expect(
        GantiPasswordState.validasiKonfirmasi('abcdx', 'abcde'),
        AppStrings.galatKonfirmasiPassword,
      );
      expect(GantiPasswordState.validasiKonfirmasi('abcde', 'abcde'), isNull);
    });
  });

  group('simpan', () {
    test('password lama salah → galat per field password_lama', () async {
      final state =
          GantiPasswordState(DummyProfilRepository(jeda: Duration.zero));

      final berhasil = await state.simpan(
        passwordLama: 'keliru',
        passwordBaru: 'baru123',
        konfirmasi: 'baru123',
      );

      expect(berhasil, isFalse);
      expect(
        state.galat?.galatField['password_lama'],
        AppStrings.galatPasswordLama,
      );
      expect(state.menyimpan, isFalse);
      state.hapusGalat();
      expect(state.galat, isNull);
    });

    test('berhasil; password baru berlaku untuk penggantian berikutnya',
        () async {
      final state =
          GantiPasswordState(DummyProfilRepository(jeda: Duration.zero));

      expect(
        await state.simpan(
          passwordLama: DummyAuthRepository.password,
          passwordBaru: 'baru123',
          konfirmasi: 'baru123',
        ),
        isTrue,
      );
      expect(state.galat, isNull);
      expect(
        await state.simpan(
          passwordLama: DummyAuthRepository.password,
          passwordBaru: 'lagi123',
          konfirmasi: 'lagi123',
        ),
        isFalse,
      );
    });
  });
}
