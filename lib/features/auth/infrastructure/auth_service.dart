import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl =
      'https://68e4d5538e116898997d27f9.mockapi.io/api/';

  Future<Map<String, dynamic>?> login(mobileNumber, password) async {
    try {
      final response = await http.get(
        Uri.parse(
          '$baseUrl/registration?mobile_number=$mobileNumber&password=$password',
        ),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        if (data.isNotEmpty) {
          return data.last;
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<Map<String, dynamic>?> signup({
    required String firstName,
    required String lastName,
    required int age,
    required int mobileNumber,
    required String username,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/registration'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'firstName': firstName,
          'lastName': lastName,
          'age': age,
          'mobile_number': mobileNumber,
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
