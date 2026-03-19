part of '../../fxa.dart';

class _VoiceChanger {
  const _VoiceChanger._(this._baseUrl);

  final String _baseUrl;

  Future<List<Character>> listCharacters() async {
    final request = await http.post(
      Uri.parse('$_baseUrl/api/v1/voicechanger/characters'),
      headers: {'Authorization': _authorization},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);

    if (js is List) {
      final list = List.from(js);
      final items = list
          .map((e) => Map<String, dynamic>.from(e))
          .map((e) => Character.fromJson(e))
          .toList();

      return items;
    }

    return [];
  }

  Future<Task> enqueue(
    String blobId,
    String characterId, {
    double noiseScale = 0.4,
    int transpose = 0,
    String? callback,
  }) async {
    final data = <String, String>{
      "blobId": blobId,
      "characterId": characterId,
      "noiseScale": noiseScale.toString(),
      "transpose": transpose.toString(),
    };

    final cb = callback;
    if (cb != null) {
      data['callback'] = cb;
    }

    final request = await http.post(
      Uri.parse('$_baseUrl/api/v1/voicechanger/request'),
      body: data,
      headers: {'Authorization': _authorization},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);

    final js = jsonDecode(jsStr);
    final map = js as Map;

    final m = Map<String, dynamic>.from(map);
    final g = Task.fromJson(m);
    return g;
  }
}
