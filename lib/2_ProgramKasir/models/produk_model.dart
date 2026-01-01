class Produk {
  String _id;
  String _nama;
  String _kategori;
  int _harga;
  int _stok;

  Produk(this._id, this._nama, this._kategori, this._harga, this._stok);

  String get id => _id;
  String get nama => _nama;
  String get kategori => _kategori;
  int get harga => _harga;
  int get stok => _stok;

  set harga(int value) {
    if (value < 0) {
      throw Exception("Harga tidak boleh negatif boy");
    }
    _harga = value;
  }

  set stok(int value) {
    if (value < 0) {
      throw Exception("Stok tidak boleh negatif!");
    }
    _stok = value;
  }

  factory Produk.fromJson(Map<String, dynamic> json) {
    return Produk(
      json["id"] ?? '',
      json["nama"] ?? '',
      json["kategori"] ?? '',
      json["harga"] is int
          ? json["harga"]
          : int.tryParse(json["harga"].toString()) ?? 0,
      json["stok"] is int
          ? json["stok"]
          : int.tryParse(json["stok"].toString()) ?? 0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "nama": nama,
      "kategori": kategori,
      "harga": harga,
      "stok": stok
    };
  }
}
