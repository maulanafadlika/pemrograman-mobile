# Komponen navigasi — AppBar 9:669 · BottomNav 9:721 · TombolWhatsApp 17:1101

Diambil 2026-12-15 dengan `get_design_context`. Referensi tampilan, bukan kode final.

## mk/AppBar (9:669)
- Tinggi 56, latar putih, border bawah #E5E7EB, padding horizontal 16.
- Tipe Utama: ikon menu 24 (kiri) · logo kecil 32 × 34 + "BANK SAMPAH" Bold 15 primary (tengah) ·
  foto profil bulat 32 (kanan). Foto contoh di Figma = versi kecil `dumy.png` (foto default web).
- Tipe Kembali: ikon panah kiri 24, jarak 16, judul Inter SemiBold 18 #111827.

## mk/BottomNav (9:721)
- Tinggi 68, latar putih, border atas #E5E7EB, 3 tab sama lebar: Beranda (home) · Riwayat (list) · Kartu (card).
- Tab: pil 60 × 30 radius 16 berisi ikon 24, jarak 4, label 12.
  - Aktif: pil primary-50, ikon primary, label SemiBold primary.
  - Tidak aktif: tanpa pil, ikon abu, label Medium #6B7280.

## mk/TombolWhatsApp (17:1101)
- Lingkaran 56 berisi ikon WhatsApp bulat (aset Figma → `assets/images/tombol_whatsapp.png`,
  berbeda dari `whatsapp.png` web yang berbentuk kotak).
- Bayangan: 0 2 2 #0000001F dan 0 6 7 #0000002E.
- Posisi (PRD 4.1): kanan bawah, di atas bottom navigation, hanya di layar utama.
