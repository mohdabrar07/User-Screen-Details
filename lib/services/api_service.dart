import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  final String baseUrl = "https://jsonplaceholder.typicode.com/users";

  Future<List<User>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        return body.map((dynamic item) => User.fromJson(item)).toList();
      } else {
        throw Exception("Failed to load users list");
      }
    } catch (e) {
      throw Exception("Check your internet connection");
    }
  }

  Future<User> fetchSingleUser(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/$id'));
      
      if (response.statusCode == 200) {
        Map<String, dynamic> body = jsonDecode(response.body);
        return User.fromJson(body); // Converts the single JSON map to a User object
      } else {
        throw Exception("Server couldn't find user profile");
      }
    } catch (e) {
      throw Exception("Failed to load user profile details");
    }
  }
}