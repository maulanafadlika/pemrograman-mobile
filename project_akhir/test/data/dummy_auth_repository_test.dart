import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/dummy_auth_repository.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late DummyAuthRepository repository;

  setUp(() => repository = DummyAuthRepository(jeda: Duration.zero));

  TypeMatcher<AppException> galat(JenisGalat jenis) =>
      isA<AppException>().having((e) => e.jenis, 'jenis', jenis);

  group('login', () {
    test('berhasil dengan email, tanpa peduli huruf besar dan spasi', () async {
      final nasabah = await repository.login(
        login: '  Budi@Contoh.id ',
        password: DummyAuthRepository.password,
      );

      expect(nasabah, DummyAuthRepository.nasabah);
    });

    test('berhasil dengan ID member', () async {
      final nasabah = await repository.login(
        login: 'm.001.1.2021',
        password: DummyAuthRepository.password,
      );

      expect(nasabah.idMember, 'M.001.1.2021');
    });

    test('password salah → galat validasi pada field login', () async {
      await expectLater(
        repository.login(login: 'budi@contoh.id', password: 'salah'),
        throwsA(
          galat(JenisGalat.validasi).having(
            (e) => e.galatField['login'],
            'galatField[login]',
            AppStrings.galatKredensialSalah,
          ),
        ),
      );
    });

    test('akun tidak ada → pesan sama dengan password salah', () async {
      await expectLater(
        repository.login(
          login: 'tidakada@contoh.id',
          password: DummyAuthRepository.password,
        ),
        throwsA(
          galat(JenisGalat.validasi).having(
            (e) => e.pesan,
            'pesan',
            AppStrings.galatKredensialSalah,
          ),
        ),
      );
    });

    test('akun admin ditolak', () async {
      await expectLater(
        repository.login(
          login: DummyAuthRepository.emailAdmin,
          password: DummyAuthRepository.password,
        ),
        throwsA(galat(JenisGalat.aksesDitolak)),
      );
    });
  });

  group('sesi', () {
    test('kosong sebelum login', () async {
      expect(await repository.sesiAktif(), isNull);
    });

    test('tersimpan setelah login dan hilang setelah logout', () async {
      await repository.login(
        login: DummyAuthRepository.emailNasabah,
        password: DummyAuthRepository.password,
      );
      expect(await repository.sesiAktif(), DummyAuthRepository.nasabah);

      await repository.logout();
      expect(await repository.sesiAktif(), isNull);
    });

    test('login gagal tidak membuat sesi', () async {
      await expectLater(
        repository.login(login: 'budi@contoh.id', password: 'salah'),
        throwsA(isA<AppException>()),
      );
      expect(await repository.sesiAktif(), isNull);
    });
  });
}
