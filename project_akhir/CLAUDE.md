# Bank Sampah – Aplikasi Mobile Nasabah (Flutter)

Project akhir mata kuliah Pemrograman Mobile — Mokhamad Fadlika Maulana (NIM 20230801194).
Versi mobile (Android) khusus role nasabah dari web Laravel "Bank Sampah Faida Cendikia Perdana" yang sudah berjalan (database sudah ada). Fitur & tampilan 1:1 dengan web nasabah.

## Acuan
- docs/BRD Mobile Nasabah Bank Sampah v0.3.pdf
- docs/PRD Mobile Nasabah Bank Sampah v0.3.pdf — navigasi (4), design tokens (5), spesifikasi layar (6), validasi (7), API (8), model data (9), teknis (10), skenario uji (11)
- docs/aset/ — logo.png, member_card_template.png, garbage.png, whatsapp.png, dumy.png
- Figma (lihat bagian "Desain")

## Aturan kerja
- Kerjakan per langkah. Jelaskan dulu rencananya; setelah selesai beri ringkasan + cara cek, lalu BERHENTI dan tunggu persetujuan.
- Commit git lokal per langkah (Conventional Commits: feat:, fix:, refactor:, test:, docs:). Jangan push tanpa izin.
- Perubahan terfokus: hanya file yang relevan dengan langkah yang sedang dikerjakan.
- Jangan menyentuh repo Laravel/database dari project ini; API dikerjakan terpisah di repo Laravel.
- Lingkungan: Windows (PowerShell) + VS Code, Flutter SDK di `C:\Flutter`. Project ada di dalam monorepo `pemrograman_mobile` (folder `project_akhir`, repo git sudah ada dengan remote origin) — commit hanya untuk file di dalam folder ini, jangan sentuh folder pert1–pert14 lainnya. Jalankan `flutter run -d chrome` selama pengembangan; fitur perangkat (secure storage, PDF, galeri) diuji di emulator Android.

## Scope
- Konversi & Pencairan hanya riwayat + status (read-only), tidak ada pengajuan.
- Login email atau ID member (nomor anggota, mis. M.001.1.2021) + password, sama seperti web; tidak ada registrasi & lupa password. Label field: "Email atau ID Member".
- Profil: ganti/hapus foto (galeri, maks 2 MB), ganti password (min 5 karakter + konfirmasi), unduh manual book, keluar.
- Online-only, Android dulu. Saldo & saldo berjalan selalu dari backend, aplikasi tidak menghitung.

## Aturan teknis
### Umum
- MAKSIMAL 300 baris per file. Lebih dari itu → pecah.
- Penamaan: istilah domain Bahasa Indonesia (Konversi, Pencairan, Penimbangan, saldoBerjalan, idMember); istilah teknis Bahasa Inggris (Repository, State, fetch). Nama file snake_case.
- Teks UI, pesan galat, dan pesan sukses dalam Bahasa Indonesia, konsisten dengan istilah di web.
- Waktu Asia/Jakarta; tanggal dari/ke API dalam ISO 8601.
- Jangan membuat abstraksi, helper, atau folder spekulatif yang belum dibutuhkan.

### Flutter
- Lapisan satu arah: pages → state (ChangeNotifier/provider) → repository (interface) → services/api_client. Widget DILARANG memanggil http langsung.
- Repository: DummyRepository dulu, nanti ApiRepository tanpa mengubah UI.
- Tidak ada nilai hardcode di widget: warna/ukuran/teks dari AppColors, AppSpacing, AppTextStyles, AppStrings.
- build() > ±80 baris → ekstrak widget. Widget yang dipakai ulang → satu file di widgets/.
- Model immutable, fromJson null-safe, tanpa `dynamic` di UI.
- Galat terpusat: HTTP → AppException; 401 = logout otomatis ke Login; 422 = pesan per field.
- Pakai `const` sebisa mungkin; Consumer/Selector sekecil mungkin.
- Setiap layar data: loading, galat (+ Coba lagi), kosong. Daftar: pull-to-refresh + pagination 15/halaman.
- Sebelum commit: `dart format .` dan `flutter analyze` harus 0 issue (flutter_lints + prefer_const_constructors, avoid_print).
- Test minimal: unit test utils/format & parsing model; widget test Login.

### Backend
- Kontrak API mengikuti PRD bagian 8 (base `/api/nasabah`, Sanctum Bearer token, daftar `paginate(15)` dengan meta).
- Implementasi API dikerjakan terpisah di repo Laravel; di sini hanya ApiRepository + api_client.

## Arsitektur Flutter
- Package: provider, http, flutter_secure_storage, intl, google_fonts, image_picker, pdf, printing, path_provider, url_launcher.
- lib/: config/, models/, data/ (repository), services/, state/, utils/, widgets/, pages/

## Design tokens (tema hijau-putih)
- primary #15803D · primary-dark #14532D · primary-50 #F0FDF4 · ikon-bg #DCFCE7 · whatsapp #22C55E
- bg #F9FAFB · surface #FFFFFF · text #111827 · text-2 #6B7280 · border #E5E7EB · masuk #16A34A · keluar #DC2626
- Gradien kartu saldo #14532D → #15803D. Kartu radius 16 + shadow ringan. Tombol rounded-full. Font Inter.
- Badge (bg-100 / teks-800 / border-200): Penimbangan green, Konversi purple, Pencairan red, Penyesuaian blue, Jasa Angkut indigo, Bagi Hasil yellow; Menunggu yellow, Disetujui/Selesai/Sudah Diterima green, Ditolak red, Proses yellow, Bagi Hasil Pengurus orange; Jadwal: Hari Ini green, Akan Datang blue, Selesai gray.
- Format: "Rp. 25.835"; "9 Nov 2026"; "9 Nov 2026, 15.40"; "Senin, 9 November 2026".

## Navigasi
- App bar putih: ☰ · logo + "BANK SAMPAH" hijau · avatar (→ Profil).
- Drawer: header logo + "BANK SAMPAH FAIDA CENDIKIA PERDANA" + ×; menu Beranda, Konversi, Transaksi Penimbangan, Pencairan Dana, Jadwal, Profil; kartu bawah "Bank Sampah Untuk Lingkungan Yang Lebih Bersih".
- Bottom nav: Beranda · Riwayat · Kartu. Tombol WhatsApp mengambang di layar utama.
- Ikon mata di kartu saldo: tampil ↔ "Rp. •••••••".

## Desain (Figma)
File: https://www.figma.com/design/Pkw3NxXyXSgW1CEknXVQsX — fileKey `Pkw3NxXyXSgW1CEknXVQsX`, halaman "2. Mockup & Prototype" (2:2).
- Saat mengerjakan satu layar, panggil `get_design_context` HANYA untuk node layar itu. Jangan memanggil seluruh halaman (kuota terbatas).
- Simpan ringkasan hasilnya di docs/design-notes/<ID>.md agar tidak dipanggil ulang.
- Hasil Figma = referensi tampilan, bukan kode final; warna/ukuran tetap dari design tokens di atas.

| ID | Layar | nodeId |
|---|---|---|
| S-01 | Splash | 10:535 |
| S-02 | Login | 10:545 |
| S-03 | Beranda | 10:577 |
| S-04 | Konversi | 11:784 |
| S-05 | Transaksi Penimbangan | 11:846 |
| S-06 | Pencairan Dana | 11:929 |
| S-07 | Jadwal | 11:982 |
| S-08 | Riwayat Saldo | 10:709 |
| S-09 | Kartu Anggota | 10:812 |
| S-10 | Profil | 11:1040 |
| S-11 | Ganti Password | 11:1123 |
| C-01 | Drawer | 10:871 |
| C-02 | Bottom Sheet Ganti Foto | 11:1162 |

Komponen: AppBar 9:669 · BottomNav 9:721 · Button 9:728 · Input 9:729 · SaldoCard 32:1233 · ListItem 9:771 · TransaksiCard 9:772 · JadwalCard 9:781 · SectionHeader 9:790 · MenuRow 9:793 · InfoBox 9:810 · Badge 9:644 · TombolWhatsApp 17:1101.

## Daftar periksa sebelum selesai
- Hanya file yang relevan yang diubah; tidak ada file > 300 baris.
- `dart format .` dan `flutter analyze` bersih; test yang relevan lulus.
- Teks UI Bahasa Indonesia dan konsisten dengan web.
- Tampilan sudah dibandingkan dengan node Figma layar terkait.
- Commit sudah dibuat; belum di-push.
