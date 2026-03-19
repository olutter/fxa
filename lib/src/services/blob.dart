part of '../../fxa.dart';

class _Blob {
  const _Blob._(this._baseUrl);

  final String _baseUrl;

  String getUrl(String blobId) {
    return '$_baseUrl/api/v1/blob/download/$blobId';
  }

  Future<List<Blob>> list([String? parent]) async {
    final parentId = parent;

    final url = parentId == null ? 'blob/list' : 'blob/list?parentId=$parentId';

    final request = await http.get(
      Uri.parse('$_baseUrl/api/v1/$url'),
      headers: {'Authorization': _authorization},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);

    if (js is List) {
      final list = List.from(js);
      final items = list
          .map((e) => Map<String, dynamic>.from(e))
          .map((e) => Blob.fromJson(e))
          .toList();

      return items;
    }

    return [];
  }

  Future<Blob> item(String id, {bool includeChildren = false}) async {
    final url = 'blob/$id?includeChildren=$includeChildren';

    final request = await http.get(
      Uri.parse('$_baseUrl/api/v1/$url'),
      headers: {'Authorization': _authorization},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);

    final jsMap = Map.from(js);
    final item = Blob.fromJson(Map<String, dynamic>.from(jsMap));

    return item;
  }

  Future<Blob?> upload(
    Uint8List file,
    String filename,
    void Function(int sentBytes, int totalBytes) progress,
  ) async {
    final blob = await uploadHelper(file, filename, (x, y) {});

    return blob;
  }
}
