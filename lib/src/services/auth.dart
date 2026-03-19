part of '../../fxa.dart';

class _Auth {
  const _Auth._(this._baseUrl);

  final String _baseUrl;

  Future<Token> loginWithTelegram(String fragment) async {
    final request = await http.post(
      Uri.parse('$_baseUrl/api/v1/auth/loginWithTelegram'),
      body: {'fragment': fragment},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);
    final map = js as Map;

    final m = Map<String, dynamic>.from(map);
    return Token.fromJson(m);
  }

  Future<Token> loginWithMobile(String mobile, String password) async {
    final request = await http.post(
      Uri.parse('$_baseUrl/api/v1/auth/loginWithMobile'),
      body: {'mobile': mobile, 'password': password},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);
    final map = js as Map;

    final m = Map<String, dynamic>.from(map);
    return Token.fromJson(m);
  }

  Future<Token> preSignIn(String mobile) async {
    final request = await http.post(
      Uri(path: '/api/v1/auth/presignin'),
      body: {'mobile': mobile},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);
    final map = js as Map;

    final m = Map<String, dynamic>.from(map);
    return Token.fromJson(m);
  }

  Future<Token> signIn(String secretKey, int otp) async {
    final request = await http.post(
      Uri(path: '/api/v1/auth/signin'),
      body: {'secretKey': secretKey, 'otp': otp.toString()},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);
    final map = js as Map;

    final m = Map<String, dynamic>.from(map);
    return Token.fromJson(m);
  }

  Future<Map<String, dynamic>> me() async {
    final request = await http.get(
      Uri(path: '/api/v1/auth/me'),
      headers: {'Authorization': _authorization},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);
    final map = js as Map;

    final m = Map<String, dynamic>.from(map);
    return m;
  }
}
