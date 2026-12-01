import 'exceptions.dart';

abstract class Produk {
  // 1. VARIABEL (FIELDS)
  final String kode;
  String nama;
  String kategori;
  double _harga;
  int _stok;
  bool tersedia;

  // Field Nullable (Null Safety)
  String? catatan; // Tidak semua produk punya catatan
  DateTime? waktuRestockTerakhir; // Null sampai produk pernah direstok
  // 2. CONSTRUCTORS
  Produk(this.kode, this.nama, this.kategori, double harga, int stok)
      : _harga = harga,
        _stok = stok,
        tersedia = stok > 0;

  Produk.baru(String kode, String nama, String kategori, double harga)
      : this(kode, nama, kategori, harga, 0);

  Produk.restok(String kode, String nama, String kategori, double harga, int stokAwal)
      : this(kode, nama, kategori, harga, stokAwal);

  // 3. GETTERS & SETTERS
  double get harga => _harga;

  set harga(double nilai) {
    if (nilai < 0) throw ArgumentError('Harga tidak boleh negatif');
    _harga = nilai;
  }

  int get stok => _stok;

  // 4. METHODS
  String tampilkanInfo(String prefix) =>
      '$prefix $nama Rp ${harga.toStringAsFixed(0)}';

  // Pembaruan method tambahStok dengan optional positional parameter & pengisian field nullable
  void tambahStok(int jumlah, [String? catatan]) {
    _stok += jumlah;
    tersedia = stok > 0;
    waktuRestockTerakhir = DateTime.now();
    if (catatan != null) this.catatan = catatan;
  }

  void aturDiskon({required double persen, String? alasan}) {
    final potongan = harga * persen / 100; // Ditambahkan operator *
    harga -= potongan;
    print('Diskon $persen% ditetapkan${alasan != null ? ' ($alasan)' : ''}');
  }

  String cetakStruk({bool includeDiskon = false}) {
    final buffer = StringBuffer()
      ..writeln('$nama ($kategori)')
      ..writeln('Harga: Rp ${harga.toStringAsFixed(0)}') // Format Rp dan $ diperbaiki
      ..writeln('Stok tersisa: $stok');
    return buffer.toString();
  }
  void kurangiStok(int jumlah) {
    if (jumlah > stok) {
      throw StokTidakCukupException(
        'Stok $nama tidak cukup (tersedia: $stok, diminta: $jumlah)',
      );
    }
    _stok -= jumlah;
    tersedia = _stok > 0;
  }

  double hitungPajak();
}
