part of '../../fxa.dart';

class _Account {
  const _Account._(this._baseUrl);

  final String _baseUrl;

  Future<Identity> getIdentity() async {
    final request = await http.post(
      Uri.parse('$_baseUrl/api/v1/account/get-identity'),
      headers: {'Authorization': _authorization},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);
    final map = js as Map;

    final m = Map<String, dynamic>.from(map);
    final n = Identity.fromJson(m);

    return n;
  }

  Future<Identity> verifyIdentity(String nationalId, String birthDate) async {
    final request = await http.post(
      Uri.parse('$_baseUrl/api/v1/account/verify-identity'),
      body: {"nationalId": nationalId, "birthDate": birthDate},
      headers: {'Authorization': _authorization},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);
    final map = js as Map;

    final m = Map<String, dynamic>.from(map);
    final n = Identity.fromJson(m);

    return n;
  }
}
