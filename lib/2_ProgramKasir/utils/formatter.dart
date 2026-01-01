import 'package:intl/intl.dart';

class Waktu {
  Waktu();

  var sekarang = DateTime.now();
  List<String> namaHari = [
    "Senin",
    "Selasa",
    "Rabu",
    "Kamis",
    "Jumat",
    "Sabtu",
    "Minggu"
  ];
  List<String> namaBulan = [
    "Januari",
    "Februari",
    "Maret",
    "April",
    "Mei",
    "Juni",
    "Juli",
    "Agustus",
    "September",
    "Oktober",
    "November",
    "Desember"
  ];
  String get hariIni => namaHari[sekarang.weekday - 1];
  String get bulanIni => namaBulan[sekarang.month - 1];
  String get tanggalIni => "${sekarang.day}";

  get tahunIni => "${sekarang.year}";
  get menit => "${sekarang.minute}";
  get jam => "${sekarang.hour}";

  String tampilkanTanggal() {
    var formatTanggalAngka =
        "${hariIni}, ${tanggalIni.padLeft(2, '0')} - ${namaBulan.indexOf(bulanIni).toString().padLeft(2, '0')} - ${tahunIni} ";

    return formatTanggalAngka.toString();
  }

  String tampilkanJam() {
    return "$jam:$menit";
  }

  String formatHariDanJam() {
    final jam = sekarang.hour.toString().padLeft(2, '0');
    final menit = sekarang.minute.toString().padLeft(2, '0');
    return "$hariIni, ${sekarang.day} $bulanIni ${sekarang.year} - $jam:$menit";
  }
}

class FormatHarga {
  String formatRupiah(int angka) {
    final str = angka.toString();
    final buffer = StringBuffer();
    int counter = 0;

    for (int i = str.length - 1; i >= 0; i--) {
      buffer.write(str[i]);
      counter++;
      if (counter % 3 == 0 && i != 0) buffer.write(".");
    }

    return "Rp " + buffer.toString().split('').reversed.join('');
  }
}
