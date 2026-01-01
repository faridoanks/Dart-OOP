import 'package:dart_application_2/2_ProgramKasir/models/user_model.dart';
import 'package:dart_application_2/2_ProgramKasir/utils/formatter.dart';

abstract class MenuBase {
  final User users;
  MenuBase(this.users);



  List<String> get menuUser => [];
  var waktu = Waktu();
  Future<void> tampilkanMenu() async {}
}
