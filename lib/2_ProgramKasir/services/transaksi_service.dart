import 'dart:io';
import 'dart:async';
import 'dart:convert';

import 'package:dart_application_2/2_ProgramKasir/models/transaksi_model.dart';

class TransaksiJson {
  final String filePath = "../data/transaksi.json";

  Future<List<Transaksi>> muatTransaksi() async {
    final file = File(filePath);
    if (await file.exists()) {
      String baca = await file.readAsString();
      if (baca.trim().isNotEmpty) {
        var daftarJson = jsonDecode(baca);
        return daftarJson
            .map<Transaksi>((json) => Transaksi.fromJson(json))
            .toList();
      } else {
        return [];
      }
    } else {
      return [];
    }
  }

  Future<void> simpanTransaksi(Transaksi transaksiBaru) async {
    final file = File(filePath);
    List<Transaksi> daftarTransaksi = [];

    if (await file.exists()) {
      String baca = await file.readAsString();
      if (baca.trim().isNotEmpty) {
        var daftarJson = jsonDecode(baca);
        daftarTransaksi = daftarJson
            .map<Transaksi>((json) => Transaksi.fromJson(json))
            .toList();
      }
    }

    daftarTransaksi.add(transaksiBaru);

    String jsonString =
        jsonEncode(daftarTransaksi.map((t) => t.toJson()).toList());

    await file.writeAsString(jsonString, flush: true);
  }
}
