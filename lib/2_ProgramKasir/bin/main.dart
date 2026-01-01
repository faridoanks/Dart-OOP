import 'dart:convert';
import 'dart:io';
import 'package:dart_application_2/2_ProgramKasir/utils/formatter.dart';

import 'package:dart_application_2/2_ProgramKasir/services/user_service.dart';
import 'package:crypto/crypto.dart';
import 'package:dart_application_2/2_ProgramKasir/utils/menuKasir.dart';

void main() async {
  final isiUser = UserService();

  var daftarUser = await isiUser.muatUser();

  var tanggal = Waktu();

  while (true) {
    stdout.write("Silahkan isi nama user : ");
    String? namaUser = stdin.readLineSync();

    stdout.write("Silahkan isi password user : ");
    String? passwordUser = stdin.readLineSync();

    bool apakahUserAda = false;
    var hashPassword = sha256.convert(utf8.encode(passwordUser!)).toString();

    for (var user in daftarUser) {
      if (namaUser == user.nama || hashPassword == user.password) {
        apakahUserAda = true;
        print("==============================");
        print("     Program Kasir Toko       ");
        print("==============================");
        print("Tanggal : ${tanggal.tampilkanTanggal()}");
        print("Nama : $namaUser");
        print("Posisi : ${user.posisi}");
        print("Selamat Datang $namaUser !\n\n");

        if (user.posisi == "kasir") {
          var menuKasir = MenuKasir(user);
          await menuKasir.tampilkanMenu();
          break;
        } else if (user.posisi == "supervisor") {
          
        }
      }
    }
    if (!apakahUserAda) {
      print("Maaf User Tidak Ditemukan");
      continue;
    }
  }
}
