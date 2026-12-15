import 'dart:typed_data';

import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/data/profil_repository.dart';
import 'package:bank_sampah_nasabah/models/profil.dart';
import 'package:bank_sampah_nasabah/services/app_exception.dart';
import 'package:bank_sampah_nasabah/services/pemilih_foto.dart';
import 'package:bank_sampah_nasabah/state/foto_profil_state.dart';
import 'package:bank_sampah_nasabah/state/profil_state.dart';
import 'package:flutter_test/flutter_test.dart';

const _galat = AppException(JenisGalat.jaringan, 'Tidak ada koneksi.');
const _urlBaru = 'https://contoh.id/storage/photos/baru.jpg';

class _RepoPalsu implements ProfilRepository {
  _RepoPalsu({this.gagal = false, this.galatUnggah, this.fotoUrl});

  final bool gagal;
  final AppException? galatUnggah;
  final String? fotoUrl;
  final List<String> diunggah = [];
  int dihapus = 0;

  @override
  Future<Profil> ambilProfil() async {
    if (gagal) throw _galat;
    return Profil(
      nama: 'Budi',
      idMember: 'M.001.1.2021',
      kategori: 'UMUM',
      email: '',
      noTelepon: '',
      alamat: '',
      fotoUrl: fotoUrl,
    );
  }

  @override
  Future<String?> unggahFoto(FotoDipilih foto) async {
    final galat = galatUnggah;
    if (galat != null) throw galat;
    diunggah.add(foto.namaFile);
    return _urlBaru;
  }

  @override
  Future<void> hapusFoto() async => dihapus++;

  @override
  Future<void> gantiPassword({
    required String passwordLama,
    required String passwordBaru,
    required String konfirmasi,
  }) async {}

  @override
  Future<Uint8List> unduhManualBook() async {
    if (gagal) throw _galat;
    return Uint8List.fromList([1, 2, 3]);
  }
}

FotoDipilih _foto(String nama, int ukuran) =>
    FotoDipilih(namaFile: nama, isi: Uint8List(ukuran));

Future<ProfilState> _siap(
  _RepoPalsu repo, {
  FotoDipilih? dipilih,
  FotoProfilState? sesi,
}) async {
  final state = ProfilState(
    repo,
    fotoSesi: sesi,
    pilihFoto: () async => dipilih,
  );
  await state.muat();
  return state;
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

  group('gantiFoto', () {
    test('batal memilih → null, tidak mengunggah', () async {
      final repo = _RepoPalsu();
      final state = await _siap(repo);
      expect(await state.gantiFoto(), isNull);
      expect(repo.diunggah, isEmpty);
    });

    test('bukan gambar / > 2 MB ditolak sebelum unggah (PRD 7.2)', () async {
      final repo = _RepoPalsu();
      final pdf = await _siap(repo, dipilih: _foto('kartu.pdf', 10));
      expect(await pdf.gantiFoto(), AppStrings.galatFotoBukanGambar);

      final besar = await _siap(
        repo,
        dipilih: _foto('foto.jpg', ProfilState.batasUkuranFoto + 1),
      );
      expect(await besar.gantiFoto(), AppStrings.galatFotoTerlaluBesar);
      expect(repo.diunggah, isEmpty);
    });

    test('tepat 2 MB berhasil; foto tampil di seluruh aplikasi', () async {
      final repo = _RepoPalsu();
      final sesi = FotoProfilState();
      final state = await _siap(
        repo,
        sesi: sesi,
        dipilih: _foto('FOTO.PNG', ProfilState.batasUkuranFoto),
      );

      expect(await state.gantiFoto(), AppStrings.fotoDiperbarui);
      expect(repo.diunggah, ['FOTO.PNG']);
      expect(state.data?.fotoUrl, _urlBaru);
      expect(state.memprosesFoto, isFalse);
      expect(sesi.diganti, isTrue);
      expect(sesi.isi?.length, ProfilState.batasUkuranFoto);
    });

    test('galat 422 dari server ditampilkan per field foto', () async {
      const galat = AppException(
        JenisGalat.validasi,
        'Data tidak valid.',
        galatField: {'foto': 'File harus berupa gambar'},
      );
      final state = await _siap(
        _RepoPalsu(galatUnggah: galat),
        dipilih: _foto('foto.jpg', 10),
      );
      expect(await state.gantiFoto(), 'File harus berupa gambar');
      expect(state.data?.fotoUrl, isNull);
    });
  });

  test('hapusFoto: foto kembali ke default', () async {
    final repo = _RepoPalsu(fotoUrl: _urlBaru);
    final sesi = FotoProfilState()..setelahUnggah(Uint8List(1));
    final state = await _siap(repo, sesi: sesi);

    expect(await state.hapusFoto(), AppStrings.fotoDihapus);
    expect(repo.dihapus, 1);
    expect(state.data?.fotoUrl, isNull);
    expect(sesi.diganti, isTrue);
    expect(sesi.isi, isNull);

    sesi.reset();
    expect(sesi.diganti, isFalse);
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
