import 'dart:convert';

import 'package:dart_application_2/2_ProgramKasir/models/user_model.dart';
import 'package:dart_application_2/2_ProgramKasir/services/user_service.dart';
import 'package:crypto/crypto.dart';

class Autentikasi {
  List<User> daftarUser = [];
  Autentikasi(this.daftarUser);

  Future<User?> login(String inputNama, String inputPassword) async {
    final userService = UserService();
    daftarUser = await userService.muatUser();
    var hashPassword = sha256.convert(utf8.encode(inputPassword)).toString();
    for (var user in daftarUser) {
      if (inputNama == user.nama && hashPassword == user.password) {
        return user;
      }
    }
    print("User Tidak Ditemukan");
    return null;
  }
}

