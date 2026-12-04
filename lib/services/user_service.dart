import 'dart:convert';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class UserService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/users';

  Future<List<UserModel>> getUsers() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        final users =
            jsonData.map((item) => UserModel.fromJson(item)).toList();

        developer.log(
          'Berhasil mengambil ${users.length} data pengguna',
          name: 'UserService',
        );
        return users;
      } else {
        developer.log(
          'Gagal memuat pengguna (Kode Status: ${response.statusCode})',
          name: 'UserService',
        );
        throw Exception(
          'Gagal memuat pengguna (Kode Status: ${response.statusCode})',
        );
      }
    } catch (e, stackTrace) {
      developer.log(
        'Terjadi kesalahan jaringan: $e',
        name: 'UserService',
        error: e,
        stackTrace: stackTrace,
      );
      throw Exception('Terjadi kesalahan jaringan: $e');
    }
  }
}