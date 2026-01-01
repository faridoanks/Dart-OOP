import 'dart:io';

import 'package:dart_application_2/2_ProgramKasir/models/user_model.dart';
import 'package:dart_application_2/2_ProgramKasir/services/produk_service.dart';
import 'package:dart_application_2/2_ProgramKasir/services/transaksi_service.dart';
import 'package:dart_application_2/2_ProgramKasir/services/user_service.dart';
import 'package:dart_application_2/2_ProgramKasir/models/transaksi_model.dart';
import 'package:dart_application_2/2_ProgramKasir/utils/menuBase.dart';
import 'package:dart_application_2/2_ProgramKasir/utils/formatter.dart';

class MenuKasir extends MenuBase {
  final User _kasirAktif;

  MenuKasir(this._kasirAktif) : super(_kasirAktif);
  User get kasirAktif => _kasirAktif;
  final UserService user = UserService();

  get tampilkanTanggalLengkap => waktu.tampilkanTanggal();
  get tampilkanJam => waktu.tampilkanJam();
  var hargaFormat = FormatHarga();

  List<String> get menuUtama => [
        "Lihat Daftar Produk",
        "Mulai Transaksi",
        "Lihat Riwayat Transaksi",
        "Keluar"
      ];

  @override
  Future<void> tampilkanMenu() async {
    while (true) {
      for (var i = 0; i < menuUtama.length; i++) {
        print("${i + 1}. ${menuUtama[i]}");
      }
      stdout.write("Pilih Menu : ");
      String? inputMenuKasir = stdin.readLineSync();

      if (inputMenuKasir == null || inputMenuKasir.isEmpty) {
        print("Tolong input sesuatu");
        continue;
      }

      int? inputMenuKasirInt = int.tryParse(inputMenuKasir);
      if (inputMenuKasirInt == null) {
        print("Input harus angka!");
        continue;
      }

      if (inputMenuKasirInt < 1 || inputMenuKasirInt > menuUtama.length) {
        print("Menu tidak ada");
        continue;
      }

      switch (inputMenuKasirInt) {
        case 1:
          await lihatDaftarProduk();
          break;
        case 2:
          await mulaiTransaksi();
          break;
        case 3:
          await lihatRiwayatTransaksi();
          break;
        case 4:
          print("terimakasih sudah datang");
          exit(0);
      }
    }
  }

  Future<void> lihatDaftarProduk() async {
    var produk = ProdukJson();
    var daftarProduk = await produk.muatProduk();
    List<String> pilihan = ["Lihat Semua Produk", "Cari Produk", "Kembali"];

    while (true) {
      print("==============================");
      print("     Lihat Produk Toko       ");
      print("==============================");
      for (var i = 0; i < pilihan.length; i++) {
        print("${i + 1}. ${pilihan[i]}");
      }
      stdout.write("Pilih opsi berdasarkan angka ( Ex : 2) : ");
      String? opsiLihat = stdin.readLineSync();
      int? opsiLihatInt = int.parse(opsiLihat!);
      switch (opsiLihatInt) {
        case 1:
          for (var i = 0; i < daftarProduk.length; i++) {
            var barang = daftarProduk[i];
            print("${i + 1}. Kode Produk : ${barang.id}");
            print("   Nama Produk : ${barang.nama}");
            print("   Kategori : ${barang.kategori}");
            print("   Harga Satuan : ${barang.harga}");
            print("   Stok : ${barang.stok}");
          }
          stdout.write("Klik Enter untuk kembali : ");
          stdin.readLineSync();

          break;
        case 2:
          while (true) {
            stdout.write("Cari produk berdasarkan nama/id :  ");
            String? cariProduk = stdin.readLineSync();

            if (cariProduk != null && cariProduk.isNotEmpty) {
              var hasilPencarian = daftarProduk.where((produk) =>
                  cariProduk == produk.id ||
                  produk.nama.toLowerCase().contains(cariProduk.toLowerCase()));

              if (hasilPencarian.isNotEmpty) {
                var produkDicari = hasilPencarian.first;

                print("Produk ditemukan !");
                print("------------------");
                print("Kode : ${produkDicari.id}");
                print("Kategori : ${produkDicari.kategori}");
                print("Nama Produk : ${produkDicari.nama}");
                print("Harga : ${produkDicari.harga}");
                print("Jumlah Stok : ${produkDicari.stok}");

                stdout.write("Apa ingin cari lagi ? (y/n) : ");
                String? cariLagi = stdin.readLineSync();
                if (cariLagi == "y" || cariLagi == "Y") {
                  continue;
                } else {
                  break;
                }
              } else {
                print("Produk tidak ditemukan");
                continue;
              }
            } else {
              print("Harap ngisi yang benar!");
              continue;
            }
          }
        case 3:
          print("Halaman dialihkan ke Menu Utama");
          return;
        default:
          print("Ga jelas bet inputnya");
          break;
      }
    }
  }

  Future<void> mulaiTransaksi() async {
    var produk = ProdukJson();
    var daftarProduk = await produk.muatProduk();
    var transaksi = TransaksiJson();
    var daftarTransaksi = await transaksi.muatTransaksi();
    List<TransaksiItem> keranjang = [];

    print("==============================");
    print("     Mulai Transaksi Baru     ");
    print("==============================");

    while (true) {
      stdout.write("Masukkan ID produk (atau ketik 'selesai'): ");
      String? cariIdProduk = stdin.readLineSync();

      if (cariIdProduk == null || cariIdProduk == "") {
        print("Tolong input sesuatu");
        continue;
      } else if (cariIdProduk == "selesai") {
        break;
      }

      var hasilPencarianId =
          daftarProduk.where((produk) => cariIdProduk == produk.id);

      if (hasilPencarianId.isEmpty || hasilPencarianId == null) {
        print("Produk tidak ditemukan !");
        continue;
      }

      var hasilProduk = hasilPencarianId.first;
      var transaksiItem = TransaksiItem(hasilProduk.id, hasilProduk.nama,
          hasilProduk.harga, hasilProduk.stok);

      print("Nama Produk : ${hasilProduk.nama}");
      print("Harga       : ${hargaFormat.formatRupiah(hasilProduk.harga)}");

      stdout.write("Jumlah Beli : ");
      String? jumlahBeli = stdin.readLineSync();
      int? jumlahBeliInt = int.parse(jumlahBeli!);

      bool apakahStokAda =
          hasilProduk.stok >= 0 || hasilProduk.stok! < 1 ? true : false;

      if (apakahStokAda) {
        keranjang.add(TransaksiItem(hasilProduk.id, hasilProduk.nama,
            hasilProduk.harga, jumlahBeliInt));
        hasilProduk.stok = hasilProduk.stok! - jumlahBeliInt;
        print("Item Berhasil Ditambahkan ke Keranjang !");

        stdout.write("Tambah produk lain? (y/n): ");
        String? lanjut = stdin.readLineSync();

        if (lanjut == null || lanjut.toLowerCase() != "y") {
          break;
        }
      } else {
        print("Stok tidak mencukupi");
        continue;
      }
    }
    if (keranjang.isEmpty) {
      print("Keranjang masih kosong");
      return;
    }

    int total =
        keranjang.fold(0, (sum, item) => sum + (item.harga! * item.jumlah!));
    while (true) {
      print("--------Rincian Belanja-------");

      for (var i = 0; i < keranjang.length; i++) {
        var detailProduk = keranjang[i];
        print(
            "$i. ${detailProduk.nama}   x${detailProduk.jumlah} = ${detailProduk.harga! * detailProduk.jumlah!}");
      }
      print("------------------------------");
      print(
          "Total                        = Rp ${hargaFormat.formatRupiah(total)}\n");

      stdout.write("Masukkan Pembayaran     : Rp ");
      String? pembayaran = stdin.readLineSync();
      int? pembayaranInt = int.tryParse(pembayaran!);

      if (pembayaranInt == null) {
        print("Mohon input angka");
        continue;
      }

      if (total > pembayaranInt) {
        print("Uang tidak cukup !");
        continue;
      }
      int? kembalian = pembayaranInt - total;
      print(
          "Kembalian                    = Rp ${hargaFormat.formatRupiah(kembalian)}\n");

      var transaksiBaru = Transaksi(
          "TRX${DateTime.now().millisecondsSinceEpoch}",
          kasirAktif.nama,
          keranjang,
          tampilkanTanggalLengkap,
          tampilkanJam,
          total,
          pembayaranInt,
          kembalian);

      transaksiBaru.simpanStruk();

      await transaksi.simpanTransaksi(transaksiBaru);

      print("Transaksi berhasil disimpan masse !");

      break;
    }
  }

  Future<void> lihatRiwayatTransaksi() async {
    var transaksi = TransaksiJson();
    var daftarStrukTransaksi = await transaksi.muatTransaksi();

    if (daftarStrukTransaksi.isEmpty) {
      print("========================================");
      print("      Riwayat Transaksi Masih Kosong     ");
      print("========================================");
      stdout.write("Tekan Enter untuk kembali ke menu utama...");
      stdin.readLineSync();
      return;
    }

    while (true) {
      print("========================================");
      print("       Riwayat Transaksi Toko           ");
      print("========================================");
      for (var i = 0; i < daftarStrukTransaksi.length; i++) {
        Transaksi struk = daftarStrukTransaksi[i];
        print(
            "${i + 1}. ${struk.idTransaksi} | ${struk.namaKasir} | ${hargaFormat.formatRupiah(struk.total)}");
        if (i + 1 == daftarStrukTransaksi.length) {
          var batasStruk = daftarStrukTransaksi.length + 1;
          print("${batasStruk}. Kembali Ke Menu Utama");
          print("----------------------------------------");
        }
      }
      stdout.write("Pilih nomor transaksi untuk lihat detail : ");
      var inputLihatRiwayatTransaksi = stdin.readLineSync();
      var inputLihatRiwayatTransaksiInt =
          int.parse(inputLihatRiwayatTransaksi!);

      if (inputLihatRiwayatTransaksiInt < 1 ||
          inputLihatRiwayatTransaksiInt > daftarStrukTransaksi.length + 1) {
        print("nomor salah");
        continue;
      } else if (inputLihatRiwayatTransaksiInt == null ||
          inputLihatRiwayatTransaksi == "") {
        print("Tolong input sesuatu");
        continue;
      } else if (inputLihatRiwayatTransaksiInt ==
          daftarStrukTransaksi.length + 1) {
        print("Kembali");
        return;
      }

      var struk = daftarStrukTransaksi[inputLihatRiwayatTransaksiInt - 1];

      print("Detail Transaksi");
      print(struk.idTransaksi);
      print("Tanggal  : ${struk.tanggal}");
      print("Jam      : ${struk.jam}");
      print("Kasir    : ${struk.namaKasir}");

      print("----------------------------------------");
      print("ID         : ${struk.idTransaksi}");
      print("Nama Kasir : ${struk.namaKasir}");
      print("Tanggal    : ${struk.tanggal}");
      print("Jam        : ${struk.jam}");
      print("----------------------------------------");
      print("Nama Barang".padRight(15) +
          "Qty".padRight(5) +
          "Harga".padRight(12) +
          "Subtotal".padRight(12));
      print("-" * 50);

      for (var item in struk.items) {
        print(item.nama.toString().padRight(15) +
            item.jumlah.toString().padRight(5) +
            hargaFormat.formatRupiah(item.harga as int).padRight(12) +
            hargaFormat.formatRupiah(item.harga * item.jumlah).padRight(12));
      }
      print("-" * 50);
      print("Total      : ${hargaFormat.formatRupiah(struk.total)}");
      print("Bayar      : ${hargaFormat.formatRupiah(struk.bayar)}");
      print("Kembalian  : ${hargaFormat.formatRupiah(struk.kembalian)}");
      print("-" * 50);
      stdout.write("Tekan Enter untuk Kembali");
      stdin.readLineSync();
    }
  }
}
