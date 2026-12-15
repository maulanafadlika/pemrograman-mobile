import 'dart:typed_data';

import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/state/profil_state.dart';
import 'package:flutter_test/flutter_test.dart';

const _galat = AppException(JenisGalat.jaringan, 'Tidak ada koneksi.');

class _RepoPalsu implements ProfilRepository {
  _RepoPalsu({this.gagal = false});

  final bool gagal;

  @override
  Future<Profil> ambilProfil() async {
    if (gagal) throw _galat;
    return const Profil(
      nama: 'Budi',
      idMember: 'M.001.1.2021',
      kategori: 'UMUM',
      email: '',
      noTelepon: '',
      alamat: '',
    );
  }

  @override
  Future<Uint8List> unduhManualBook() async {
    if (gagal) throw _galat;
    return Uint8List.fromList([1, 2, 3]);
  }
}

void main() {
  test('muat: berhasil mengisi data; gagal mengisi galat', () async {
    final berhasil = ProfilState(_RepoPalsu());
    await berhasil.muat();
    expect(berhasil.data?.nama, 'Budi');
    expect(berhasil.galat, isNull);

    final gagal = ProfilState(_RepoPalsu(gagal: true));
    await gagal.muat();
    expect(gagal.data, isNull);
    expect(gagal.galat, _galat);
  });

  test('unduhManualBook menyimpan PDF dengan nama berkas web', () async {
    final disimpan = <String>[];
    final state = ProfilState(
      _RepoPalsu(),
      simpanPdf: (nama, _) async {
        disimpan.add(nama);
        return '/dokumen/$nama';
      },
    );

    final unduhan = await state.unduhManualBook();

    expect(disimpan, [ProfilState.namaFileManualBook]);
    expect(unduhan?.namaFile, 'manual-book-nasabah.pdf');
    expect(unduhan?.lokasi, '/dokumen/manual-book-nasabah.pdf');
    expect(state.mengunduhManualBook, isFalse);
  });

  test('unduhManualBook gagal → null', () async {
    final state = ProfilState(
      _RepoPalsu(gagal: true),
      simpanPdf: (_, __) async => null,
    );
    expect(await state.unduhManualBook(), isNull);
    expect(state.mengunduhManualBook, isFalse);
  });
}
