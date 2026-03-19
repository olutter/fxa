part of '../../fxa.dart';

class _Payment {
  const _Payment._(this._baseUrl);

  final String _baseUrl;

  Future<List<Price>> listPrices() async {
    final request = await http.get(
      Uri(path: '$_baseUrl/v1/payment/prices'),
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);
    final jsList = List.from(js);

    final items = jsList
        .map((e) => Map<String, dynamic>.from(e))
        .map((e) => Price.fromJson(e))
        .toList();

    return items;
  }

  Future<Pay> request(int coins, {int gateway = 0}) async {
    final request = await http.post(
      Uri(path: '$_baseUrl/v1/payment/request'),
      body: {'coins': coins.toString(), 'gateway': gateway.toString()},
    );

    final buffer = request.bodyBytes;
    final jsStr = utf8.decode(buffer);
    final js = jsonDecode(jsStr);
    final jsMap = Map.from(js);

    final item = Pay.fromJson(Map<String, dynamic>.from(jsMap));

    return item;
  }
}
