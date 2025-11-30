import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:int_prep/user/models/models.user.dart';

class ApiService {
  static const String baseUrl = "https://jsonplaceholder.typcode.com/users";

  static Future<List<User>> fetchUser() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => User.fromJson(json)).toList();
    } else {
      throw Exception("Failed");
    }
  }
}
