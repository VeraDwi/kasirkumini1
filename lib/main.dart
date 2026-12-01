import 'models/exceptions.dart';
import 'models/keranjang.dart';
import 'models/produk_makanan.dart';

void main() {
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
  final keranjang = Keranjang()..tambah(produk, jumlah: 5); // Sengaja melebihi stok (2)

  // Pengujian Exception Handling
  try {
    final transaksi = keranjang.checkout();
    print('Checkout berhasil: ${transaksi.idTransaksi}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses checkout selesai diproses.'); // Selalu dieksekusi
  }

  // Pengujian Null Safety Operator
  print(produk.catatan ?? 'Belum ada catatan');
}