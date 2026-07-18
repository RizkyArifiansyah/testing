import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/user_model.dart';

class UserService {
  static const _baseUrl = 'https://reqres.in/api/users';
  static const _apiKey = 'free_user_3GetlLq6qWfgikpufAAIr58Dvyq';

  Future<UserPage> fetchUsers({required int page, required int perPage}) async {
    final uri = Uri.parse('$_baseUrl?page=$page&per_page=$perPage');
    final response = await http.get(
      uri,
      headers: const {'x-api-key': _apiKey, 'Accept': 'application/json'},
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to load users (${response.statusCode})');
    }

    final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
    final data = (jsonBody['data'] as List<dynamic>? ?? const [])
        .map((item) => UserModel.fromJson(item as Map<String, dynamic>))
        .toList();

    return UserPage(
      users: data,
      page: jsonBody['page'] as int? ?? page,
      totalPages: jsonBody['total_pages'] as int? ?? page,
    );
  }
}
