import 'dart:io';

import 'package:dart_application_2/2_ProgramKasir/utils/input.dart';

dynamic input(String prompt) {
  stdout.write(prompt);
  String? gua = stdin.readLineSync();

  String? guafix = gua!.trim();

  if (guafix == null) {
    print("input lu kosong");
    return null;
  }

  int? guaInt = int.tryParse(guafix);
  if (guaInt != null) {
    return guaInt;
  } else {
    return guafix;
  }
}

void main() {
  var masukanBarang = input("Masukkan barang");
  var masukanHarga = input("Masukkan harga");

  if (masukanHarga is String) {
    print("Huruf $masukanBarang");
  } else {
    print("g valid");
  }
  if (masukanHarga is int) {
    print("Angka $masukanHarga");
  } else {
    print("g valid");
  }
}
