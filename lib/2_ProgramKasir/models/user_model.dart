class User {
  String _id;
  String _nama;
  String _password;
  String _posisi;
 
  User(this._id, this._nama, this._password, this._posisi);

  String get id => _id;
  String get nama => _nama;
  String get password => _password;
  String get posisi => _posisi;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(json["id"], json["nama"], json["password"], json["posisi"]);
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "nama": nama, "password": password, "posisi": posisi};
  }

}
