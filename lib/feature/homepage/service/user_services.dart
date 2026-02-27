import 'dart:convert';
import 'package:oficina_flutter/feature/homepage/model/user.dart';
import 'package:http/http.dart' as http;

class UserServices {
  Future<List<User>> getUsers() async {
    try {
      List<User> lista = [];
      final url = Uri.parse("http://72.61.60.204:3003");

      final response = await http.get(url);

      final decodedData = jsonDecode(response.body);

      lista = decodedData.map<User>((json) => User.fromJson(json)).toList();

      return lista;
    } catch (error) {
      rethrow;
    }
  }
}
