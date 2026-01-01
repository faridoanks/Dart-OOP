import 'dart:io';
import 'dart:async';
import 'dart:convert';

import 'package:dart_application_2/2_ProgramKasir/models/produk_model.dart';

class ProdukJson {
  Future <List<Produk>> muatProduk() async {
    final file = File("../data/produk.json");
    if (await file.exists()) {
      String baca = await file.readAsString();
      if (baca.trim().isNotEmpty) {
        var daftarJson = jsonDecode(baca);
        return daftarJson.map<Produk>((json) => Produk.fromJson(json)).toList();
      } else {
        return [];
      }
    } else {
      return [];
    }
  }
}
