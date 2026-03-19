part of '../../fxa.dart';

class Token {
  const Token({
    required this.value,
  });

  factory Token.fromJson(Map<String, dynamic> json) {
    final String jwt = json['jwt'];

    return Token(value: jwt);
  }

  final String value;

  Map<String, dynamic> toJson() {
    return {
      'value': value,
    };
  }

  @override
  String toString() {
    return _jsonEncoder.convert(toJson());
  }
}
