import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dart_application_2/2_ProgramKasir/models/user_model.dart';

class UserService {
  Future<List<User>> muatUser() async {
    final fileUser = File('../data/users.json');

    if (await fileUser.exists()) {
      String baca = await fileUser.readAsString();
      if (baca.trim().isNotEmpty) {
        var dataJson = jsonDecode(baca);
        return dataJson.map<User>((json) => User.fromJson(json)).toList();
      } else {
        return [];
      }
    } else {
      return [];
    }
  }
}
