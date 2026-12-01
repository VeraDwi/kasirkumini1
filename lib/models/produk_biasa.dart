import "produk.dart";

// Jembatan SEMENTARA
class ProdukBiasa extends Produk {
  // 1. Konstruktor Utama (menggunakan super parameter Dart)
  ProdukBiasa(
      super.kode,
      super.nama,
      super.kategori,
      super.harga,
      super.stok,
      );

  // 2. Named Constructor .baru
  ProdukBiasa.baru(String kode, String nama, String kategori, double harga)
      : super.baru(kode, nama, kategori, harga);

  // 3. Named Constructor .restok (Typo String diperbaiki)
  ProdukBiasa.restok(
      String kode,
      String nama,
      String kategori,
      double harga,
      int stokAwal,
      ) : super.restok(kode, nama, kategori, harga, stokAwal);

  // 4. Tambahkan ini jika Produk sudah memiliki method abstrak hitungPajak()
  @override
  double hitungPajak() => harga * 0.10;
}