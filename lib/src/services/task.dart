part of '../../fxa.dart';

class _Task {
  const _Task._(this._baseUrl);

  final String _baseUrl;

  Future<Task> item(String id) async {
    final request = await http.post(
      Uri.parse('$_baseUrl/api/v1/task/status'),
      body: {'id': id},
      headers: {'Authorization': _authorization},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);

    final jsMap = Map.from(js);
    final item = Task.fromJson(Map<String, dynamic>.from(jsMap));

    return item;
  }
}
