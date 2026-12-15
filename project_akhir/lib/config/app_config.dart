/// Konfigurasi aplikasi yang bukan bagian dari tampilan.
abstract final class AppConfig {
  /// Nomor WhatsApp admin dalam format internasional tanpa "+" atau spasi,
  /// mis. "6281234567890". BELUM DIKETAHUI: isi sesuai nomor di web.
  /// Selama kosong, tombol WhatsApp menampilkan pesan "belum diatur".
  static const String nomorWhatsAppAdmin = '';
}
