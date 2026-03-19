part of '../../fxa.dart';

class Pay {
  const Pay({
    required this.redirectionUrl,
    required this.coins,
    required this.total,
    required this.transcationFee,
  });

  factory Pay.fromJson(Map<String, dynamic> json) {
    final String redirectionUrl = json['redirectionUrl'];
    final int coins = json['coins'];
    final int total = json['total'];
    final int transcationFee = json['transcationFee'];

    return Pay(
      redirectionUrl: redirectionUrl,
      coins: coins,
      total: total,
      transcationFee: transcationFee,
    );
  }

  static List<Pay> fromJsonArray(List<Map<String, dynamic>> json) {
    final list = json.map((e) => Pay.fromJson(e)).toList();

    return list;
  }

  final String redirectionUrl;
  final int coins;
  final int total;
  final int transcationFee;

  Map<String, dynamic> toJson() {
    return {
      "redirectionUrl": redirectionUrl,
      "coins": coins,
      "total": total,
      "transcationFee": transcationFee,
    };
  }

  @override
  String toString() {
    return _jsonEncoder.convert(toJson());
  }
}
