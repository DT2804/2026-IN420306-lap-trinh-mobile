import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _authBase = 'https://dummyjson.com';
  static const Duration _timeout = Duration(seconds: 15);

  // ---------- Bước 1: GET ----------
  static Future<String?> getRandomFact() async {
    try {
      final response = await http
          .get(Uri.parse('https://catfact.ninja/fact'))
          .timeout(_timeout);
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return data['fact'] as String?;
      }
      throw Exception('Máy chủ trả về mã ${response.statusCode}');
    } on SocketException {
      throw Exception('Không có kết nối Internet');
    } on TimeoutException {
      throw Exception('Máy chủ phản hồi quá lâu');
    }
  }

  // ---------- Bước 3: POST ----------
  static Future<String?> registerAPI(
      String name, String email, String password) {
    return _post('$_authBase/users/add',
        {'firstName': name, 'email': email, 'password': password});
  }

  static Future<String?> loginAPI(String username, String password) {
    return _post('$_authBase/auth/login',
        {'username': username, 'password': password});
  }

  /// Trả về null nếu thành công, hoặc chuỗi thông báo lỗi nếu thất bại.
  static Future<String?> _post(String url, Map<String, dynamic> body) async {
    try {
      final response = await http
          .post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      )
          .timeout(_timeout);
      // dummyjson: 200 (đăng nhập) hoặc 201 (tạo mới) là thành công
      if (response.statusCode == 200 || response.statusCode == 201) {
        return null;
      }
      final data = jsonDecode(response.body);
      return data['message']?.toString() ?? 'Thao tác thất bại';
    } on SocketException {
      return 'Không có kết nối Internet';
    } on TimeoutException {
      return 'Máy chủ phản hồi quá lâu';
    } on FormatException {
      return 'Dữ liệu trả về không đúng định dạng JSON';
    } catch (e) {
      return 'Lỗi không xác định: $e';
    }
  }
}