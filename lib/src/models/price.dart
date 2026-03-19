part of '../../fxa.dart';

class Price {
  const Price({required this.coins, required this.fee});

  factory Price.fromJson(Map<String, dynamic> json) {
    final int coins = json['coins'];
    final int fee = json['fee'];

    return Price(coins: coins, fee: fee);
  }

  final int coins;
  final int fee;

  static List<Price> fromJsonArray(List<Map<String, dynamic>> json) {
    final list = json.map((e) => Price.fromJson(e)).toList();

    return list;
  }
}
