class TransaksiItem {
  String _id;
  String _nama;
  int _harga;
  int _jumlah;

  TransaksiItem(this._id, this._nama, this._harga, this._jumlah) {}

  String get id => _id;
  String get nama => _nama;
  int get harga => _harga;
  int get jumlah => _jumlah;

  set jumlah(int value) {
    if (value <= 0) throw Exception("Jumlah harus lebih dari 0");
    _jumlah = value;
  }

  factory TransaksiItem.fromJson(Map<String, dynamic> json) {
    return TransaksiItem(
        json['id'] ?? '',
        json['nama'] ?? '',
        json['harga'] is int
            ? json['harga']
            : int.tryParse(json['harga'].toString()) ?? 0,
        json['jumlah'] is int
            ? json['jumlah']
            : int.tryParse(json['jumlah'].toString()) ?? 0);
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "nama": nama, "harga": harga, "jumlah": jumlah};
  }
}

class Transaksi {
  String _idTransaksi;
  String _namaKasir;
  List<TransaksiItem> _items = <TransaksiItem>[];
  String _tanggal;
  String _jam;
  int _total;
  int _bayar;
  int _kembalian;

  Transaksi(this._idTransaksi, this._namaKasir, this._items, this._tanggal,
      this._jam, this._total, this._bayar, this._kembalian) {
    if (_total < 0) throw Exception("Total tidak boleh negatif");
    if (_bayar < 0) throw Exception("Bayar tidak boleh negatif");
    if (_kembalian < 0) throw Exception("Kembalian tidak boleh negatif");
  }

  String get idTransaksi => _idTransaksi;
  String get namaKasir => _namaKasir;
  List<TransaksiItem> get items => _items;
  String get tanggal => _tanggal;
  String get jam => _jam;
  int get total => _total;
  int get bayar => _bayar;
  int get kembalian => _kembalian;

  set bayar(int value) {
    if (value < _total) {
      throw Exception("Bayar harus lebih dari 0");
    }
    _bayar = value;
    _kembalian = value - _total;
  }

  void simpanStruk() {
    print("==============================");
    print("       Struk Pembayaran       ");
    print("==============================");
    print("Tanggal : $tanggal");
    print("Tanggal : $jam");
    print("Kasir   : $namaKasir");
    print("------------------------------");
    print("${'No'.padRight(4)}"
        "${'Nama Barang'.padRight(15)}"
        "${'Harga'.padLeft(10)}"
        "${'Qty'.padLeft(5)}"
        "${'Subtotal'.padLeft(12)}");
    print("------------------------------------------------");
    for (var i = 0; i < items.length; i++) {
      var barang = items[i];
      var subtotal = barang.harga * barang.jumlah;
      print("${(i + 1).toString().padRight(4)}"
          "${barang.nama.padRight(15)}"
          "${barang.harga.toString().padLeft(10)}"
          "${barang.jumlah.toString().padLeft(5)}"
          "${subtotal.toString().padLeft(12)}");
    }
    print("------------------------------------------------");
    print("Total      : $total");
    print("Bayar      : $bayar");
    print("Kembalian  : $kembalian");
    print("================================================");
    print("       Terima Kasih telah berbelanja            ");
    print("================================================");
  }

  factory Transaksi.fromJson(Map<String, dynamic> json) {
  return Transaksi(
    json['idTransaksi'] ?? '',
    json['namaKasir'] ?? '',
    (json["items"] as List)
        .map((item) => TransaksiItem.fromJson(item))
        .toList(),
    json["tanggal"]?.toString() ?? '',
    json["jam"]?.toString() ?? '',
    json['total'] is int
        ? json['total']
        : int.tryParse(json['total'].toString()) ?? 0,
    json['bayar'] is int
        ? json['bayar']
        : int.tryParse(json['bayar'].toString()) ?? 0,
    json['kembalian'] is int
        ? json['kembalian']
        : int.tryParse(json['kembalian'].toString()) ?? 0,
  );
}

Map<String, dynamic> toJson() {
  return {
    "idTransaksi": idTransaksi,
    "namaKasir": namaKasir,
    "items": items.map((item) => item.toJson()).toList(),
    "tanggal": tanggal,
    "jam": jam,
    "total": total,
    "bayar": bayar,
    "kembalian": kembalian
  };
}


  Map<String, dynamic> fromJson() {
    return {
      "idTransaksi": idTransaksi,
      "namaKasir": namaKasir,
      "items": items.map((item) => item.toJson()).toList(),
      "tanggal": tanggal,
      "total": total,
      "bayar": bayar,
      "kembalian": kembalian
    };
  }
}
